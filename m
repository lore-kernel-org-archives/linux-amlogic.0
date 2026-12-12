Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0160606A31A
	for <linux-amlogic@archiver.kernel.org>; Sat, 12 Dec 2026 10:31:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MFvNMJKp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FSrewYnBIh21r/GYXybyxec5F85Q8RdVOYoQN1ATIZ0=; b=MFvNMJKpVGmpFYYHAIQKGGePVI
	a88UOBBr6eEfo1PhTt6ISCTxZyG8tBkUuppBWxCc6wC6TnN8TB5LGfGjw+YEyDvqRhsHvOCUXEGma
	1nz2pErD3yv5SGQ6lV/bTOXEvgpG7gufO4IM9h5R3hNBbHXsqkfsqNKvJWWRm5Kyd2ti7drTUSmcP
	Ou/jL72K1gRv/3AiVAIuSHCIZU46WCvY5aq/OgjtUKUP02C3CZ94gnw3Mm09cDzJT2OK5pfVcAyU5
	iSdO3qjqVgcZKHZq2cSDoWXXz/Gc88Rk21ASKk3n979pjhsl5vSUMyNHp2NkKs5DfOI5z/vuhL45o
	mIy1gNRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKOP-00000002r2j-2Lwh;
	Sat, 12 Dec 2026 10:31:55 +0000
Received: from mail-wm1-f41.google.com ([209.85.128.41])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNg-00000002qBk-2b0m
	for linux-amlogic@lists.infradead.org;
	Sat, 12 Dec 2026 10:31:11 +0000
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-49d05d51553so12369165e9.2
        for <linux-amlogic@lists.infradead.org>; Sat, 12 Dec 2026 02:31:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071467; x=1797676267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zxie58zR4/JW7vqsXzF1LKErCaPavjE15MsKw9L73R8=;
        b=ofOBONJFpyB3qh6x3yjZzpxgAtEIWDb/hESUUb03fw4FoAa7iUgSYQG0HvEMME+pCC
         RNOvmTZq2zqxA7RdkYhyHmbB49Z+BPd+92C6Qahadx2cJFdp23k+737Y6FJCiOrWPbvo
         kDqIXMLSQHtCMj5T0jE9P+FklTep196rmHUtl2GigeFoGseLwdJ+65GC6luVf55w+qes
         etWuE34cqeDM9WWbfHxCm0WQOiP1a2rgmxH5Nxyx6lCPHeqifZmACtD8lIJ67nhgkmge
         xnCFJR3jEHEp9jIU3q0tM2lKZjr76Zjy/E6oXpcBIDIByJuY9+rFQYtIODlCjiGo0FHR
         TTkw==
X-Forwarded-Encrypted: i=1; AL+hErHS7tHrsYSfa5Y4+B2BMHmELgeez7Znmm+sBAjDYkTsCvHF6ukCGam4kNJCVyzm1BM1nCzi0zCjHoHqjMRR@lists.infradead.org
X-Gm-Message-State: APuU4Z961iKRq8zqeb+mjOMCyD+h8nBn4hUlTpk6d0IOpzZqC5c9RwBT
	rhX797f5puVMjZCkgi4YphnZ6+GkEAqocmpLIaIoiWrSatEMTLmoI6q1
X-Gm-Gg: AZFdTZdYehmMRiuBakYGIJ//kQgmcdtSeS5fQ2fRHlVzYtAxv4VpB9fWtnmlg3bBPex
	FLC8qYRoC9QR7ccFXvuvHRnQrF85fW6vmfrq0PU86sYEaZ43NcG39zVr+XJCRJoumt4J793/Oow
	3ozxzhl4ZX+0k3zoW3TLjWoiIOYn0X1JZXi/moX9rW7GFbP8QacdYXg4ypJkSbdnSzLfwQem36Z
	TzRHr9xc2PopTqfsziZDODLOpnHWK3PsPDRMujxLDHgrpAnyRv98kJy92KMXMiOcMZr8wOYygdp
	5jUSTAeeXrz7cc53WNGPPtVH4v1goV7u5cdgFXqCFcWCYgBaFUUlebwR6I78lGbTKhzlKP33Tno
	GvO0juayYjoqxpfjRplPEgMxp6SPUKe2G1ALJnRrN3S2kAtiUaInlx2lPruhaT/fR+Naf+gSYEc
	98T1EY2VKloZSeHKt6ebimZfHGj6gXp9FeJBvITtPan2mTqVoe6qNtP8Egf208oA58H4E7OHKoj
	0ra3R/gZlrCNFbVkqTcGDHM9TKSK0F2x3JxPShF3uw8eAvyfENPbpmdVsmtj4cfj2I9BQziPF9a
	XP54zxpKSW2eeiY/n01OYAtQLjhzYit6OMllgaNpzq2GBKmgMx1X7hoWC33pL5Tl4btgU0LHXao
	+c+pq7vsP3+X5hBYSrB0ffes/
X-Received: by 2002:a05:600c:5493:b0:4bc:2e1b:ba0f with SMTP id 5b1f17b1804b1-4bc368d04bemr15841805e9.26.1797071466720;
        Sat, 12 Dec 2026 02:31:06 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:06 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 8/9] phy: amlogic: phy-meson-g12a-usb3-pcie: add T7 support
Date: Sat, 12 Dec 2026 10:30:54 +0000
Message-ID: <20261212103055.170862-9-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_023108_854060_A2A2A3D1 
X-CRM114-Status: GOOD (  19.42  )
X-Spam-Score: -1.0 (-)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

USB 3 devices on the Amlogic T7 only connect at high speed. The chip
has the G12A USB3 + PCIe combo PHY, but nothing sets it up.

The G12A sequence alone is not enough on the T7. The PHY must be held
in reset and released, the way the vendor driver does. The USB 3 lane
also needs its reference clock, spread spectrum and transmit levels set
in the USB control registers, and two analog settings differ from the
G12A.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../phy/amlogic/phy-meson-g12a-usb3-pcie.c    | 108 +++++++++++++++++-
 1 file changed, 103 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/amlogic/phy-meson-g12a-usb3-pcie.c b/drivers/phy/amlogic/phy-meson-g12a-usb3-pcie.c
index f94c08b17267..de65c9b2d2b6 100644
--- a/drivers/phy/amlogic/phy-meson-g12a-usb3-pcie.c
+++ b/drivers/phy/amlogic/phy-meson-g12a-usb3-pcie.c
@@ -10,6 +10,7 @@
 #include <linux/bitfield.h>
 #include <linux/bitops.h>
 #include <linux/clk.h>
+#include <linux/delay.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/phy/phy.h>
@@ -50,22 +51,50 @@
 	#define PHY_R5_PHY_CR_ACK				BIT(16)
 	#define PHY_R5_PHY_BS_OUT				BIT(17)
 
+#define PHY_R6							0x18
+	#define PHY_R6_SEL					GENMASK(18, 17)
+
+#define USB_R3							0x0c
+	#define USB_R3_P30_REF_SSP_EN				BIT(13)
+	#define USB_R3_P31_PCS_TX_DEEMPH_3P5DB			GENMASK(25, 20)
+
+#define USB_R7							0x1c
+	#define USB_R7_P31_SSC_EN				BIT(0)
+	#define USB_R7_P31_SSC_RANGE				GENMASK(3, 1)
+	#define USB_R7_P31_PCS_TX_DEEMPH_6DB			GENMASK(21, 16)
+	#define USB_R7_P31_PCS_TX_SWING_FULL			GENMASK(31, 25)
+
 #define PCIE_RESET_DELAY					500
 
+enum phy_g12a_usb3_pcie_soc {
+	PHY_G12A_USB3_PCIE_G12A,
+	PHY_G12A_USB3_PCIE_T7,
+};
+
 struct phy_g12a_usb3_pcie_priv {
 	struct regmap		*regmap;
 	struct regmap		*regmap_cr;
+	struct regmap		*regmap_usb;
 	struct clk		*clk_ref;
 	struct reset_control	*reset;
 	struct phy		*phy;
 	unsigned int		mode;
+	enum phy_g12a_usb3_pcie_soc soc;
 };
 
 static const struct regmap_config phy_g12a_usb3_pcie_regmap_conf = {
 	.reg_bits = 8,
 	.val_bits = 32,
 	.reg_stride = 4,
-	.max_register = PHY_R5,
+	.max_register = PHY_R6,
+};
+
+static const struct regmap_config phy_t7_usb3_regmap_conf = {
+	.name = "usb",
+	.reg_bits = 8,
+	.val_bits = 32,
+	.reg_stride = 4,
+	.max_register = USB_R7,
 };
 
 static int phy_g12a_usb3_pcie_cr_bus_addr(struct phy_g12a_usb3_pcie_priv *priv,
@@ -193,12 +222,57 @@ static const struct regmap_config phy_g12a_usb3_pcie_cr_regmap_conf = {
 	.disable_locking = true,
 };
 
+static int phy_t7_usb3_reset(struct phy_g12a_usb3_pcie_priv *priv)
+{
+	int ret;
+
+	ret = reset_control_assert(priv->reset);
+	if (ret)
+		return ret;
+
+	usleep_range(100, 200);
+
+	ret = reset_control_deassert(priv->reset);
+	if (ret)
+		return ret;
+
+	usleep_range(100, 200);
+
+	return 0;
+}
+
+static void phy_t7_usb3_setup(struct phy_g12a_usb3_pcie_priv *priv)
+{
+	regmap_update_bits(priv->regmap, PHY_R6, PHY_R6_SEL,
+			   FIELD_PREP(PHY_R6_SEL, 2));
+
+	regmap_update_bits(priv->regmap_usb, USB_R3, USB_R3_P30_REF_SSP_EN,
+			   USB_R3_P30_REF_SSP_EN);
+
+	regmap_update_bits(priv->regmap_usb, USB_R7,
+			   USB_R7_P31_SSC_EN | USB_R7_P31_SSC_RANGE |
+			   USB_R7_P31_PCS_TX_DEEMPH_6DB |
+			   USB_R7_P31_PCS_TX_SWING_FULL,
+			   USB_R7_P31_SSC_EN |
+			   FIELD_PREP(USB_R7_P31_SSC_RANGE, 2) |
+			   FIELD_PREP(USB_R7_P31_PCS_TX_DEEMPH_6DB, 0x20) |
+			   FIELD_PREP(USB_R7_P31_PCS_TX_SWING_FULL, 127));
+
+	regmap_update_bits(priv->regmap_usb, USB_R3,
+			   USB_R3_P31_PCS_TX_DEEMPH_3P5DB,
+			   FIELD_PREP(USB_R3_P31_PCS_TX_DEEMPH_3P5DB, 0x15));
+}
+
 static int phy_g12a_usb3_init(struct phy *phy)
 {
 	struct phy_g12a_usb3_pcie_priv *priv = phy_get_drvdata(phy);
+	bool t7 = priv->soc == PHY_G12A_USB3_PCIE_T7;
 	int data, ret;
 
-	ret = reset_control_reset(priv->reset);
+	if (t7)
+		ret = phy_t7_usb3_reset(priv);
+	else
+		ret = reset_control_reset(priv->reset);
 	if (ret)
 		return ret;
 
@@ -208,6 +282,9 @@ static int phy_g12a_usb3_init(struct phy *phy)
 			   PHY_R0_PCIE_USB3_SWITCH,
 			   PHY_R0_PCIE_USB3_SWITCH);
 
+	if (t7)
+		phy_t7_usb3_setup(priv);
+
 	/*
 	 * WORKAROUND: There is SSPHY suspend bug due to
 	 * which USB enumerates
@@ -219,7 +296,8 @@ static int phy_g12a_usb3_init(struct phy *phy)
 	if (ret)
 		return ret;
 
-	ret = regmap_update_bits(priv->regmap_cr, 0x1010, 0xff0, 20);
+	ret = regmap_update_bits(priv->regmap_cr, 0x1010, 0xff0,
+				 t7 ? 0x20 : 20);
 	if (ret)
 		return ret;
 
@@ -272,7 +350,7 @@ static int phy_g12a_usb3_init(struct phy *phy)
 
 	regmap_update_bits(priv->regmap, PHY_R1,
 			PHY_R1_PHY_LOS_BIAS | PHY_R1_PHY_LOS_LEVEL,
-			FIELD_PREP(PHY_R1_PHY_LOS_BIAS, 4) |
+			FIELD_PREP(PHY_R1_PHY_LOS_BIAS, t7 ? 5 : 4) |
 			FIELD_PREP(PHY_R1_PHY_LOS_LEVEL, 9));
 
 	return 0;
@@ -402,6 +480,19 @@ static int phy_g12a_usb3_pcie_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->regmap))
 		return PTR_ERR(priv->regmap);
 
+	priv->soc = (uintptr_t)of_device_get_match_data(dev);
+
+	if (priv->soc == PHY_G12A_USB3_PCIE_T7) {
+		base = devm_platform_ioremap_resource(pdev, 1);
+		if (IS_ERR(base))
+			return PTR_ERR(base);
+
+		priv->regmap_usb = devm_regmap_init_mmio(dev, base,
+							 &phy_t7_usb3_regmap_conf);
+		if (IS_ERR(priv->regmap_usb))
+			return PTR_ERR(priv->regmap_usb);
+	}
+
 	priv->regmap_cr = devm_regmap_init(dev, NULL, priv,
 					   &phy_g12a_usb3_pcie_cr_regmap_conf);
 	if (IS_ERR(priv->regmap_cr))
@@ -428,7 +519,14 @@ static int phy_g12a_usb3_pcie_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id phy_g12a_usb3_pcie_of_match[] = {
-	{ .compatible = "amlogic,g12a-usb3-pcie-phy", },
+	{
+		.compatible = "amlogic,g12a-usb3-pcie-phy",
+		.data = (void *)PHY_G12A_USB3_PCIE_G12A,
+	},
+	{
+		.compatible = "amlogic,t7-usb3-pcie-phy",
+		.data = (void *)PHY_G12A_USB3_PCIE_T7,
+	},
 	{ },
 };
 MODULE_DEVICE_TABLE(of, phy_g12a_usb3_pcie_of_match);
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
