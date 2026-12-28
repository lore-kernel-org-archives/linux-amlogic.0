Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62613606A682
	for <linux-amlogic@archiver.kernel.org>; Mon, 28 Dec 2026 12:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4N8PD1Sw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GRBfZkNJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pqndvR54XD9rZ+p+KjTWg+n1jOxf5q21CL3MEDKdoWY=; b=4N8PD1SwSDOlwzgBrFASrwRUvT
	ozjiudIULKAc0zWmQb2iwvIMNXWiqNmobFFiBCtJeyvHGBftHfgkqJvXdxuWm3EfnrWvgYs5UREBS
	5qXpDbvsLeezyOdjYtsFkebIKp5jcy2gWM5nIpcPSo9y4f54aqwyA6WLj8pLGpIvIfm9E4uaWadhV
	Cckn1H6xz/ZUSgj3xDLdw2Pv6hcQax0/haQN0tZv0/qnPJ3tm8kbQr9rmvwB0OOw9SonFzqhRf0pL
	ylUZsaGs+FHsfeIdQEu0qQgnUmvJswfYZTe55qKg+9KKI/W7v3tvQmORNC3HzlVd4cHd3bJQ6FeG5
	J5AZ28Og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9mN-00000002C8Z-0EEJ;
	Mon, 28 Dec 2026 12:24:43 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9mJ-00000002C6x-0xyM
	for linux-amlogic@lists.infradead.org;
	Mon, 28 Dec 2026 12:24:40 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so36687435e9.2
        for <linux-amlogic@lists.infradead.org>; Mon, 28 Dec 2026 04:24:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798460677; x=1799065477; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3gOK9z0BDxCcb6tnYvzGXNgA+RI1kLDNnoekemyAiYU=;
        b=GRBfZkNJjrqx6row8krVSHitJtGcxsC+31LOqHkLE48BDBJgHfs0NvFjIupAUR7g5t
         XS2iK2Tm65517GjZz/yvGiFPTinMuLgAIOhaJwiI8oRqP9LDBmEzOEMZlKvD4RXxBSv9
         OchXuJYLu/FFOZVRDaUWPc/NJu4W3vDK8sQfFL5cqntSdc0TpJZ6QZYguozFQsltyMuE
         UpZkv7pTgvYoo+PAhqDL/FT8pWdSxOHadLKBvarm29G8P736Wq7D888kXLhfNxMSsgY1
         WMpXg7nSUs+V42JOfZHTb/pkbdgtb/ZHIDVf+i9jEW7IF6L4YwkFiroNVd/W4xmUTCWW
         J8rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460677; x=1799065477;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3gOK9z0BDxCcb6tnYvzGXNgA+RI1kLDNnoekemyAiYU=;
        b=cAggW9viAzw/TKwpO10tsawfaM9tvDb32EbhXaxZB1+IdTcGHWKZPx2FksSp64pxsa
         bYytvdkMgtAzGfTnqfx0KN3dLUomP6FZrs94D3g2CAe67Wg8czGj2U+NBYwg4t+lIlzL
         Lz0U/EkppbhhEmWGJkx5EdhGmjFNN+ocGb9SZom96iX57LXx/eD9903jSeJ4pJxEjJfh
         eLws3ffntKG0MnqtDTcOaomzx1CWb+HtrOPHQ/akGDlk5bX6cvH1i/E2aPp4XeDA4RjA
         FbMWvDfClsbPAEldjNNLtjTDqkTukWYZxg1/5zGxS/RTBmytKnDptXccd4rxMdIAzUCp
         1h8g==
X-Gm-Message-State: AB4q+uEujhdEpnwhIoYRqHWMyn6NDbcxCJSvTG91yEWrhwOL5ikeF6T8
	pR9qpET7VkQlKgoUMd7j3wWbsRROQKXNgKeBqzIDYak+sS5VbNy4XJlk1S9b91Z0
X-Gm-Gg: AZFdTZdXTuqsjf5mIfM7Nqc6fN4OplVPAECckSDbLTXAjQ5+LWxsebFOlx17jz+SLAi
	sX2BxGPB+T0v5A6hhSJJvSq6TjUMvpD+xhuPPnkxFDXtS+HyWvwxavvGDuHIuAI5cJezGumHDoD
	T9xM8LTHJe+XwYAKnqZldcgHew7UvtraBtY4mo+W3KR6LFrkFXYiXIAjPFY2yPh8YMAqVMMLJhP
	vPuYK50nbucdnCTDeDxHSBhhnC7/DqSVXUoV/cQcv5dRZFW+CSM9oeZfLkEqvMUY45FwgRlI74d
	Rcgra+qXQ4pSkhnbHxCxmozqaT4YzV1XtY1UGxmgmdKut24bwxxXAhC1RMPcXDg2jvRMabCbqQB
	rvrOwQO0GRajT8Ph1EnBPQidFlesrqCA2wjWQJ9SRb7zW6TSk8HoGMRdD7aJpyjbQVqP9ZDNE5H
	Su76wpOhjekoEafKcRfbkK7tOoBn7QBrm6MHuwpt35fCfTJ78xntVUEsOVBNMECngQo6rje6VHz
	Jlsvy+/6E+pt2t+/nAa5HLlZasicfy5/DUXsjiBL/wvg8Uocki6HusUzGQ5VEiKvRlyhKDdcNED
	4jIjvSlIad2BIxTb+rTiZoy++KyI9dABMpR4UYii6dcHwmGoH+wIhWPttoRNwPfSE/s5iQDi
X-Received: by 2002:a05:600c:620b:b0:4bd:828c:22f3 with SMTP id 5b1f17b1804b1-4bdcf8b0938mr316188595e9.22.1798460677287;
        Mon, 28 Dec 2026 04:24:37 -0800 (PST)
Received: from cachyos-x8664 ([79.117.201.6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm59986904f8f.57.2026.12.28.04.24.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:24:36 -0800 (PST)
From: Josema <jomadeto@gmail.com>
To: linux-amlogic@lists.infradead.org
Subject: [PATCH 3/3] arm64: dts: amlogic: add Magicsee C400 Plus
Date: Mon, 28 Dec 2026 13:24:33 +0100
Message-ID: <20261228122433.895908-3-jomadeto@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228122433.895908-1-jomadeto@gmail.com>
References: <20261228122433.895908-1-jomadeto@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_042439_282917_0B683B67 
X-CRM114-Status: GOOD (  14.29  )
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
- SDIO WiFi (QCA9377) is limited to 50 MHz; the 100 MHz default in
  the q20x base causes the WiFi to fail on this board.
- The SD card detect GPIO is unreliable (electrical noise on the CD
  signal), so broken-cd is used to poll for card presence instead
  of relying on hotplug detection.
- Bluetooth (QCA9377) is attached to UART_A with RTS/CTS.

Signed-off-by: Josema <jomadeto@gmail.com>
---
 arch/arm64/boot/dts/amlogic/Makefile          |  1 +
 .../amlogic/meson-gxm-magicsee-c400-plus.dts  | 45 +++++++++++++++++++
 2 files changed, 46 insertions(+)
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
index 000000000000..09d978ccb290
--- /dev/null
+++ b/arch/arm64/boot/dts/amlogic/meson-gxm-magicsee-c400-plus.dts
@@ -0,0 +1,45 @@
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
+&sd_emmc_a {
+	status = "okay";
+	max-frequency = <50000000>;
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
