package test

import (
	"testing"

	"github.com/gruntwork-io/terratest/modules/terraform"
	"github.com/stretchr/testify/assert"
	"github.com/stretchr/testify/require"
)

// TestGarage applies examples/complete — creating two throwaway vehicles (one
// with albums + a modification, one bare) against the live API — asserts the
// outputs, then destroys everything.
// Requires DASHTAG_API_TOKEN in the environment.
func TestGarage(t *testing.T) {
	t.Parallel()

	opts := &terraform.Options{
		TerraformDir: "../examples/complete",
		NoColor:      true,
	}
	defer terraform.Destroy(t, opts)

	terraform.InitAndApply(t, opts)

	ids := terraform.OutputMap(t, opts, "vehicle_ids")
	require.Len(t, ids, 2, "expected two vehicles")
	assert.NotEmpty(t, ids["supra"])
	assert.NotEmpty(t, ids["daily"])
}
