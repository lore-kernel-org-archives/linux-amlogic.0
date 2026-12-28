Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7B37606A31F
	for <linux-amlogic@archiver.kernel.org>; Mon, 28 Dec 2026 17:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mJAG3q76;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+QP+mri
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=S82gUbfGvap7BdT67MEd1OgDDuAX5Tw3nhCC7dR23sI=; b=mJAG3q76WaLwCv+17NDf7+/nLm
	4ybx2rO2/gDapkVM1UIDV3soR4WEWv0eq3N6VR/xyubhPhWIJGQhq5yYEZd4zfVRZs+q9qVd096Sk
	3JsGZ0qzQX6z1x8V0o/3KZL9ZvhbZRF7Tqa2aFt8/5uOfSNOVkMhj5lyBl6OdkqcErCUBQkcNxXlK
	STH2OAy6BRBoaxTtwESkz4v4RMcefs8s0Xiap8qOkw1duS6qu8LtJIy1V4Kc/MxAalIcQcA4ceo5r
	vTm4tp5wmBahwEOc6AVSBd3Ivu2B8NWXDZIJLT3rrUppn54CX2eReEXVJ4sU4vbpmpZNtw0Ks5Rjt
	xw5/9wNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEIX-00000002cPO-2HTb;
	Mon, 28 Dec 2026 17:14:13 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEIS-00000002cO2-2pJa
	for linux-amlogic@lists.infradead.org;
	Mon, 28 Dec 2026 17:14:09 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4f16f23042fso384283f8f.0
        for <linux-amlogic@lists.infradead.org>; Mon, 28 Dec 2026 09:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798478047; x=1799082847; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7uw/NgnmsuxtQ+46GDeFE2l9Vw08w2/oT/nhnQrkxKk=;
        b=S+QP+mriiruGgxLYtdhP/6IT5qwQT02Zi8u6n6NO/kCKMqF1hkkV3OgSDYd8FWGZ2l
         ZCgjSor62Kfdt5IhdP0PTRj8+PBCdDei2PEidPcjbfxrf02ie+FfT89rkA6ZhM1i4g5M
         TReFeom7/72XMtDtChFXIVG3FjpJoQOBoUXu+udwCdDOkSqRQ6c5hyFCBrfUAh/4nXwM
         1u4M/Qkw+gBBjAqLGyLAUXh6VBRBPh6Bxy65R9tlW4ZItHGtfL+0TuGJaYZnwhb380bT
         L/OrONI8cxW2MVme6nN/pgudFGfyVzgV59nYc1Fj/c+xZl4uBTDjFbgvRJFj8lfI/nBH
         h5YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798478047; x=1799082847;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7uw/NgnmsuxtQ+46GDeFE2l9Vw08w2/oT/nhnQrkxKk=;
        b=Wsk8hAihRfszRbKoIz4pdsK93IFqPp32wvsMkWDwA1W5CKTJ5iIsp3xYTDcsGK4tjQ
         H4FmHOqaxvLGxkL2OPDdxOuFMihjB7zvBvOYsft2tNq+bS60xTC3dK66oR2r8LbJt/Me
         mx+ULuwhfLcuI4qSr5JuaceA50uHrHmQJloJc6fA0J75Bg0PZ/Z6bROaPVhU3E+tF1Vq
         2zcEqJiI+GzGhi/gN6dq9aWxZ3DwbfaMCX5f2f7IB3OHOzBlwPLRYQbLYNb1Zcb/5qmt
         oYTjVdGfcvKYHK0quHfmt5CP1aIYHO3AcdQzJVidAvfrDE0a9n5T+i7bovL4vwe4lNgW
         m4kg==
X-Gm-Message-State: AB4q+uEcZCild00Q8TGfXfGY0ZE7ZVPRlFTaf1NQ13cmDGs7v0o+r7LN
	mWK+IXBiVfNK6xdG35Zv0xjjqCh6KtYruQDeNFsP7t+dVpuev+QegTo4DdfejjfW
X-Gm-Gg: AZFdTZdS11walS37CMzrzWKVcMnuNkIsPXmI17+8b1D0pD5LNUAEOuZ8tojlmwk0s7+
	itk4vdNMG5uySB6YsmJZS4O5SR5qFbzVRlTUmHnX8wKWyXyY9lKnGoEk5X+tUn9PFCHyAcFjVKM
	W2mPyWJFgrl8CtyyWrDnXi57pnNRkxFBMlid03cWP6q/WqMCXB1hifnrizpBOfrah0IpMvhTIdo
	Emx1hn1ruRbeLAe1AmiXhoSFrJS86IEla7JciVuSNfpra3Wd4fHgslMFOvCr/bvDLwSjAbcf42G
	eTNJ/NCj9ob/DIzMdP04UbidiGDt2iZdGc8Vu30uWwNGqjgPxDKANZjtEHdnPQdrMBCRt/DJ5aI
	0rSuqEIxnzrXsOTb9C7MvqJFzZKX531ZCTT8ewRCuPod/Mlz8ah0u77F/aXXLa8IOTqua+ry3tO
	SIJqefj65YZHIUHMa10fFLFP8yp/U80BRbdH1fhtbiLd7/X9ZNiwqVkycsEzpvjU57yJCDcBV/B
	258nGC9z0QhHd2vFohNdnX3gctE66cWzU4+X6Ky7G2PZxhpIPOXMnBYn66HbPz3xIv8t4FyybQh
	emOAddGq1XLiLG20xrIEDfZ17lcIuiCYrQqTcqOVzGv9lFqJ0sMJ
X-Received: by 2002:a05:6000:4203:b0:4f1:5165:ec09 with SMTP id ffacd0b85a97d-4f15165ef47mr22294969f8f.30.1798478046516;
        Mon, 28 Dec 2026 09:14:06 -0800 (PST)
Received: from cachyos-x8664 ([79.117.201.6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f15dfa20e7sm19587129f8f.4.2026.12.28.09.14.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:14:06 -0800 (PST)
From: Josema <jomadeto@gmail.com>
To: linux-amlogic@lists.infradead.org
Subject: [PATCH v4 3/3] arm64: dts: amlogic: add Magicsee C400 Plus
Date: Mon, 28 Dec 2026 18:14:02 +0100
Message-ID: <20261228171402.4227-3-jomadeto@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228171402.4227-1-jomadeto@gmail.com>
References: <20261228171402.4227-1-jomadeto@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_091408_759084_A42BEC2B 
X-CRM114-Status: GOOD (  14.26  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add device tree for the Magicsee C400 Plus, an Amlogic S912 (GXM)
based TV box.

- Ethernet uses the internal PHY in RMII mode.
- The SD card detect GPIO is unreliable (electrical noise on the CD
  signal), so broken-cd is used to poll for card presence instead
  of relying on hotplug detection.
- Bluetooth (QCA9377) is attached to UART_A with RTS/CTS.

Signed-off-by: Josema <jomadeto@gmail.com>
---
Changes in v4:
- Add SPDX-License-Identifier header.
- Drop redundant status = "okay" from sd_emmc_b.
- Drop the sd_emmc_a override, redundant in mainline (the q20x base
  already defaults to 50 MHz; the 100 MHz comes from an Armbian/
  LibreELEC kernel patch not present upstream).
- Resend as v4 with the subject fix in the binding patch.

 arch/arm64/boot/dts/amlogic/Makefile          |  1 +
 .../amlogic/meson-gxm-magicsee-c400-plus.dts  | 40 +++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 arch/arm64/boot/dts/amlogic/meson-gxm-magicsee-c400-plus.dts

diff --git a/arch/arm64/boot/dts/amlogic/Makefile b/arch/arm64/boot/dts/amlogic/Makefile
index 369c435f03d8..18feee7a4d68 100644
--- a/arch/arm64/boot/dts/amlogic/Makefile
+++ b/arch/arm64/boot/dts/amlogic/Makefile
@@ -76,6 +76,7 @@ dtb-$(CONFIG_ARCH_MESON) += meson-gxlx-s905l-p271.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxlx-s905l-xiaomi-mibox4.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-gt1-ultimate.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-khadas-vim2.dtb
+dtb-$(CONFIG_ARCH_MESON) += meson-gxm-magicsee-c400-plus.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-mecool-kiii-pro.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-minix-neo-u9h.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-nexbox-a1.dtb
diff --git a/arch/arm64/boot/dts/amlogic/meson-gxm-magicsee-c400-plus.dts b/arch/arm64/boot/dts/amlogic/meson-gxm-magicsee-c400-plus.dts
new file mode 100644
index 000000000000..bad9e112975d
--- /dev/null
+++ b/arch/arm64/boot/dts/amlogic/meson-gxm-magicsee-c400-plus.dts
@@ -0,0 +1,40 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/dts-v1/;
+
+#include "meson-gxm.dtsi"
+#include "meson-gx-p23x-q20x.dtsi"
+#include <dt-bindings/gpio/gpio.h>
+
+/ {
+	compatible = "magicsee,c400-plus", "amlogic,s912", "amlogic,meson-gxm";
+	model = "Magicsee C400 Plus";
+};
+
+&ethmac {
+	phy-mode = "rmii";
+	phy-handle = <&internal_phy>;
+};
+
+&sd_emmc_b {
+	/delete-property/ cd-gpios;
+	/*
+	 * The card-detect GPIO is unreliable on this board (electrical noise
+	 * on the CD signal causes the card to be missed at boot), so poll for
+	 * card presence instead of relying on hotplug detection.
+	 */
+	broken-cd;
+};
+
+&uart_A {
+	status = "okay";
+	pinctrl-0 = <&uart_a_pins>, <&uart_a_cts_rts_pins>;
+	pinctrl-names = "default";
+	uart-has-rtscts;
+
+	bluetooth {
+		compatible = "qcom,qca9377-bt";
+		enable-gpios = <&gpio GPIOX_17 GPIO_ACTIVE_HIGH>;
+		max-speed = <2000000>;
+		clocks = <&wifi32k>;
+	};
+};
-- 
2.98.0


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
