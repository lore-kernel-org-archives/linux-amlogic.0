Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA15260A2601
	for <linux-amlogic@archiver.kernel.org>; Fri, 18 Dec 2026 02:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oL1hOMpn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cf7AwLA+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KYwGB7dqBXcJh8qPg5U7XsBu199euGlY3grgJK0V1f0=; b=oL1hOMpnFEOMFvwL71/h1QkZYF
	B2crFn+xo3uzycIqGi6g0plfz7b5+Ls3BrI09EpmpiOzSO0sW2wznpZOaYOjpMr0ZXx3t/XSqFQ7r
	FwNH59zGCGt4jfY/ujYGESv2ehOlyR503jjtXocvbWewvN0P0U5Jm4wfxm06+SFl5WcHsjEKiBfiM
	JvWBVcZ7mIbsrmM4bt2yPWw3Xi6hwVBssmfiKZVxr89BJPqyPwYJaLsquKsYoVpbEnDVvP1ZMLaql
	TU0qNScPJy1wNwFyJcwCerdrRoIITEJuYTDlB90wiJCQmWawxGzHwdHa/SsmIRB4Lr0DW/XlJAnYi
	ISx07u6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNdj-000000010of-4Avq;
	Fri, 18 Dec 2026 02:24:11 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNdi-000000010oB-3BiY
	for linux-amlogic@lists.infradead.org;
	Fri, 18 Dec 2026 02:24:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 23DD145A89;
	Fri, 18 Dec 2026 02:24:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797560650;
	b=jcMMJ0CC/aADbxxnHVBeX7uzI65ItPjJYHAZCWtVJHeArFg3ZSP+Seu4Cjrg3YYblA4K
	 oavawnRQoxEbtXFnca9yIsDDP7w5D760N9W7DzrX1yB6XWusDxlXVvlVDKlPrk5C9mVSe
	 PCaQ3DsONPBlCY5BDTHzuHSVbT3cg770HFDsrUViu+Tlug4AjP4uWJnOFiKHm9D+hVAJs
	 hiihSOl7D4UyDZCqmucP36ui6orNFSzrBGRbIw/JluR4Jc851vzz/OoIZt/XbujYAUwPd
	 pXE4sxTd13d1vee0O52mj6ykV7ix2ktLbx6Ycbe6hzmjfNuN6LtkG7zxwTLe7vTNy/w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797560650;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yV95X7/Fwmhu0qv9BUidwdgY9mUyE3gRte/gSBt/yF4=;
	b=c172TUBoSFAYHqRGGTUwjPJEX/2bkUZjtvQCtzbA76XQe+Jw8lfATgf/F2X+TWRiECj2
	 iJqb6ZVtqpWOX6vowPPmFT5oRzsfQZ3QZPNTXnWRSj591a4wBNgT4w6qzi17VCWlVXMIG
	 NRnmXxRJAR+yW+R5SE1WssUm3qQGuw4KQ6J73cGfhtcGz0mgJvPO34EyQdNwYHWT8H3/Q
	 zfmt/mZxlueNcYHGDLOQ849gvv37jKjqxWR1TCzsHaiQf/OXp5KqQAUAOUxJD77edtIl6
	 DkWkrevWGGzIUory/7YxEUn0H0hLDoAZJmVodwxx7V3uwVgDa4Nd6DtB1gbveBo1P8g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 538791F000DC;
	Fri, 18 Dec 2026 02:24:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797560650;
	bh=yV95X7/Fwmhu0qv9BUidwdgY9mUyE3gRte/gSBt/yF4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cf7AwLA+dL28lXTWKp9WDYvQm3so1gwrZBkb5N5BvJAzvK1oLmgs5LfrLtTYRECd3
	 5eI8Wubn/SsJGkssU6heOgAvWeeO0Z2myNKSYKweatqV4hhPpg6szc37QTD65e0FEy
	 0SNjt5HMNVWCz0/uw02GzbzNx1tCRnXszbb25pCLyWM2MaHLKwxusoKwzAlqMlymkN
	 UYhz/CZlv2pXxhlZ4CF12Bfw9LkxjT4esk0RM93b/K5ZmNhGbonPN6CNYaWzwhPRgm
	 k2L+Sp+z+VZSn8iroK+hwziGI/GSkPRwe0bZFkQqqjxhiNInr04Vx9e0sB80cvyEc+
	 G6jnPDF8jtIYw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D1894422A2;
	Fri, 18 Dec 2026 02:24:08 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Fri, 18 Dec 2026 02:24:05 +0000
Subject: [PATCH v6 2/2] thermal: amlogic: Add support for A9 thermal
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-a9-thermal-v6-2-7e7896eff6c7@amlogic.com>
References: <20261218-a9-thermal-v6-0-7e7896eff6c7@amlogic.com>
In-Reply-To: <20261218-a9-thermal-v6-0-7e7896eff6c7@amlogic.com>
To: Guillaume La Roque <glaroque@baylibre.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797560646; l=5795;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=64hkXlLJsLhAZaPDn1Wro+UgD0+LnpbSQqhemLuKXJM=;
 b=lYVK/cBqLPCKY727D3bDzHf7Gc4VhH7E4eyMSc4h3ErVfP21ol98nolGjNmf7BzjIA0uUM79/
 9xAJYReub22BGL7v+D8f0mcj8Yj+Uxoaj1hCkVVdQ8PgtGU1HQ7ovPc
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Reply-To: xianwei.zhao@amlogic.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

Add support for the Amlogic A9 thermal controller.

The A9 thermal controller uses different calibration parameters, requires
separate core and bus clocks, and supports a hardware over-temperature
reset mechanism, and restore the hardware reset configuration after resume.

Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 drivers/thermal/amlogic_thermal.c | 87 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)

diff --git a/drivers/thermal/amlogic_thermal.c b/drivers/thermal/amlogic_thermal.c
index 8971c5304e5d..aeb4a5c7fd39 100644
--- a/drivers/thermal/amlogic_thermal.c
+++ b/drivers/thermal/amlogic_thermal.c
@@ -45,6 +45,19 @@
 		 TSENSOR_CFG_REG1_DEM_EN |	\
 		 TSENSOR_CFG_REG1_CH_SEL)
 
+#define TSENSOR_CFG_REG2			0x8
+	#define TSENSOR_CFG_REG2_HITEMP_EN	BIT(31)
+	#define TSENSOR_CFG_REG2_REBOOT_EN	BIT(30)
+	#define TSENSOR_CFG_REG2_REBOOT_CODE	GENMASK(15, 4)
+	#define TSENSOR_CFG_REG2_REBOOT_TIME	GENMASK(23, 16)
+	#define TSENSOR_CFG_REG2_ENABLE		\
+		(TSENSOR_CFG_REG2_HITEMP_EN |	\
+		 TSENSOR_CFG_REG2_REBOOT_EN)
+
+#define TSENSOR_REBOOT_TIME_MAX		(0xff << 16)
+
+#define TSENSOR_TEMP_CAL		1
+
 #define TSENSOR_STAT0			0x40
 
 #define TSENSOR_STAT9			0x64
@@ -85,6 +98,7 @@ struct amlogic_thermal_soc_calib_data {
  * @u_efuse_off: register offset to read fused calibration value
  * @calibration_parameters: calibration parameters structure pointer
  * @regmap_config: regmap config for the device
+ * @reset_temp: the hardware-controlled reset temperature value
  * @use_sm: read data from secure monitor instead of efuse
  * This structure is required for configuration of amlogic thermal driver.
  */
@@ -92,6 +106,7 @@ struct amlogic_thermal_data {
 	int u_efuse_off;
 	const struct amlogic_thermal_soc_calib_data *calibration_parameters;
 	const struct regmap_config *regmap_config;
+	u32 reset_temp;
 	bool use_sm;
 };
 
@@ -104,6 +119,7 @@ struct amlogic_thermal {
 	int num_clks;
 	struct thermal_zone_device *tzd;
 	u32 trim_info;
+	u32 reset_temp_code;
 	struct meson_sm_firmware *sm_fw;
 	u32 tsensor_id;
 };
@@ -139,6 +155,53 @@ static int amlogic_thermal_code_to_millicelsius(struct amlogic_thermal *pdata,
 	return temp;
 }
 
+/*
+ * Calculate a temperature code from a temperature value .
+ * The unit of the temperature is degree milliCelsius.
+ */
+static u32 amlogic_thermal_millicelsius_to_code(struct amlogic_thermal *pdata)
+{
+	const struct amlogic_thermal_soc_calib_data *param =
+					pdata->data->calibration_parameters;
+	int millicelsius = pdata->data->reset_temp;
+
+	s64 factor, uptat, uefuse;
+	u32 temp_code;
+
+	uefuse = pdata->trim_info & TSENSOR_TRIM_SIGN_MASK ?
+			     ~(pdata->trim_info & TSENSOR_TRIM_TEMP_MASK) + 1 :
+			     (pdata->trim_info & TSENSOR_TRIM_TEMP_MASK);
+
+	factor = param->B + div_s64(millicelsius, 100);
+	factor = BIT(16) * factor;
+	factor = div_s64(factor, param->A);
+	factor = factor - uefuse;
+
+	uptat = param->n * factor;
+	uptat = div_s64(uptat, BIT(16));
+	uptat = param->m - uptat;
+
+	factor = factor * 100;
+	if (!uptat)
+		factor = (TSENSOR_TEMP_MASK - TSENSOR_TEMP_CAL) << 0x4;
+	else
+		factor = div_s64(factor, uptat);
+
+	temp_code = ((factor >> 0x4) & TSENSOR_TEMP_MASK) + TSENSOR_TEMP_CAL;
+
+	return temp_code;
+}
+
+static void amlogic_tsensor_setup_hw_reset(struct amlogic_thermal *data)
+{
+	regmap_update_bits(data->regmap, TSENSOR_CFG_REG2, TSENSOR_CFG_REG2_REBOOT_CODE,
+			   data->reset_temp_code << 0x4);
+	regmap_update_bits(data->regmap, TSENSOR_CFG_REG2, TSENSOR_CFG_REG2_REBOOT_TIME,
+			   TSENSOR_REBOOT_TIME_MAX);
+	regmap_update_bits(data->regmap, TSENSOR_CFG_REG2,
+			   TSENSOR_CFG_REG2_ENABLE, TSENSOR_CFG_REG2_ENABLE);
+}
+
 static int amlogic_thermal_enable(struct amlogic_thermal *data)
 {
 	int ret;
@@ -147,6 +210,9 @@ static int amlogic_thermal_enable(struct amlogic_thermal *data)
 	if (ret)
 		return ret;
 
+	if (data->reset_temp_code)
+		amlogic_tsensor_setup_hw_reset(data);
+
 	regmap_update_bits(data->regmap, TSENSOR_CFG_REG1,
 			   TSENSOR_CFG_REG1_ENABLE, TSENSOR_CFG_REG1_ENABLE);
 
@@ -260,6 +326,13 @@ static const struct amlogic_thermal_soc_calib_data amlogic_thermal_g12a = {
 	.n = 324,
 };
 
+static const struct amlogic_thermal_soc_calib_data amlogic_thermal_a9 = {
+	.A = 9164,
+	.B = 2747,
+	.m = 370,
+	.n = 270,
+};
+
 static const struct amlogic_thermal_data amlogic_thermal_g12a_cpu_param = {
 	.u_efuse_off = 0x128,
 	.calibration_parameters = &amlogic_thermal_g12a,
@@ -278,6 +351,13 @@ static const struct amlogic_thermal_data amlogic_thermal_a1_cpu_param = {
 	.regmap_config = &amlogic_thermal_regmap_config_g12a,
 };
 
+static const struct amlogic_thermal_data amlogic_thermal_a9_param = {
+	.use_sm			= true,
+	.calibration_parameters	= &amlogic_thermal_a9,
+	.regmap_config		= &amlogic_thermal_regmap_config_g12a,
+	.reset_temp		= 110000,
+};
+
 static const struct amlogic_thermal_data amlogic_thermal_t7_param = {
 	.use_sm			= true,
 	.calibration_parameters	= &amlogic_thermal_g12a,
@@ -297,6 +377,10 @@ static const struct of_device_id of_amlogic_thermal_match[] = {
 		.compatible = "amlogic,a1-cpu-thermal",
 		.data = &amlogic_thermal_a1_cpu_param,
 	},
+	{
+		.compatible = "amlogic,a9-thermal",
+		.data = &amlogic_thermal_a9_param,
+	},
 	{
 		.compatible = "amlogic,t7-thermal",
 		.data = &amlogic_thermal_t7_param,
@@ -341,6 +425,9 @@ static int amlogic_thermal_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	if (pdata->data->reset_temp)
+		pdata->reset_temp_code = amlogic_thermal_millicelsius_to_code(pdata);
+
 	ret = amlogic_thermal_enable(pdata);
 	if (ret)
 		return ret;

-- 
2.52.0



_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
