Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B29C606A31A
	for <linux-amlogic@archiver.kernel.org>; Tue, 22 Dec 2026 19:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JY6B1hTc;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=daika.dev header.i=@daika.dev header.a=rsa-sha256 header.s=key1 header.b=KM+Txh+X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XpHxNOCoY+lXaQaRzU0Ucchi0UT3QwFssyyFPhERTJE=; b=JY6B1hTcSaHsBQ2sdlPvN2jF20
	xCHWQOzOhEuZMLTZft/Strjz94h/am4ipikbyIPmqKrYRaRdRPeJU9MB+PqT0J6uvozeYZkR5/fPq
	+IWwdCrP9hauB6hR3e2t27T9A4YpTa6fyDPbh2jHF/h+nNFxmYxWiSl2jOAJJZNnsAv+yK/uGOFe7
	SoBUoRojE6i3q4/TKRh+JFpsInFeiEMYYfDeonfEqOQBq+vMFJwfjvSSvvlUhXVqKiTOyuJZYQUKp
	J79YNzUjlOmzkWrtLpY4i0R0Gyhn0xLu3bhwzFQti7uuWe/C0D2vKyDGtdRcoSb7qSmpJcbSmC383
	hi3Q2rUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5to-0000000BPF5-4Akv;
	Tue, 22 Dec 2026 19:51:52 +0000
Received: from out-140.mta1.migadu.com ([2001:41d0:203:375::8c] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5tc-0000000BP6j-1E2i
	for linux-amlogic@lists.infradead.org;
	Tue, 22 Dec 2026 19:51:41 +0000
X-Envelope-To: linux-amlogic@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=lP9bx6dRr6p8MIyAbDfUf1fIChGh+YXkEOxvs+EPQn4=;
 c=simple/simple; d=daika.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797969098; v=1; x=1798573898;
 b=KM+Txh+XARQOEWqLjlYUW98nTzCWHyaBsULfi9FXkBV7L/Qrhs81A+nHH3JKsbXoDSGBTsJM
 0TYhXgEWhCnpscfOw6Kb7q0rAs27sHzlfyCBJ01C70hqH82mJd4MI/rjIhScakNAk8dkLIla9Z5
 iDvXjWrL0Q9yhaCueRSuy3e/i1V8tkac2GAojzmXlW7hnMCwKftKtX4Yb5wbS1mv8kfSf3VQjrT
 55rkV4HLlymYMyBrp7KgoINvOG2SSlc+aQOun0GwiRtnpCNArdpIWlwrOx34rk7ZzZyAS1iZNyZ
 7Ys89PdbdL+Mfwzg+REvRoPdEVb6ANqB10zAEd1u0zBaQ==
X-Envelope-To: linux-amlogic@lists.infradead.org
Received: by mta12.migadu.com with ESMTPS id 80ee3792eb86d24b;
	Tue, 22 Dec 2026 19:51:37 +0000
X-Mizu-Trace-ID: 80ee3792eb86d24b
X-Migadu-Flow: FLOW_OUT
From: David Lishchyshen <david@daika.dev>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jerome Brunet <jbrunet@baylibre.com>
Cc: David Lishchyshen <david@daika.dev>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH v2 2/2] arm64: dts: amlogic: add Xiaomi TV Stick 4K
Date: Tue, 22 Dec 2026 21:50:57 +0200
Message-ID: <20261222195107.440675-3-david@daika.dev>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261222195107.440675-1-david@daika.dev>
References: <20261222195107.440675-1-david@daika.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_115140_487990_C475DC3A 
X-CRM114-Status: GOOD (  12.60  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add initial Device Tree for the Xiaomi TV Stick 4K (codename soul,
model MDZ-27-AA), an Amlogic Meson S4 S905Y4 based streaming stick.

Hardware features described:
 - 2 GiB LPDDR4 RAM
 - 8 GiB eMMC storage (HS200)
 - White PWM status LED (PWM_G)
 - PWM CPU voltage regulator (PWM_J)
 - UART_B serial console and SARADC

Note: USB controller nodes are not yet present in upstream meson-s4.dtsi;
when USB support is added, the onboard MediaTek MT7663U combo chip will
need GPIOD_6 (power) and GPIOD_10 (BT reset) managed properly, and the
Corigine xHCI node will require usb2-lpm-disable.

Signed-off-by: David Lishchyshen <david@daika.dev>
---
 arch/arm64/boot/dts/amlogic/Makefile          |   1 +
 .../amlogic/meson-s4-s905y4-xiaomi-soul.dts   | 172 ++++++++++++++++++
 2 files changed, 173 insertions(+)
 create mode 100644 arch/arm64/boot/dts/amlogic/meson-s4-s905y4-xiaomi-soul.dts

diff --git a/arch/arm64/boot/dts/amlogic/Makefile b/arch/arm64/boot/dts/amlogic/Makefile
index 369c435f03d81..4c60ef19e4f2d 100644
--- a/arch/arm64/boot/dts/amlogic/Makefile
+++ b/arch/arm64/boot/dts/amlogic/Makefile
@@ -89,6 +89,7 @@ dtb-$(CONFIG_ARCH_MESON) += meson-gxm-vega-s96.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-wetek-core2.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-s4-s805x2-aq222.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-s4-s905y4-khadas-vim1s.dtb
+dtb-$(CONFIG_ARCH_MESON) += meson-s4-s905y4-xiaomi-soul.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-sm1-a95xf3-air-gbit.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-sm1-a95xf3-air.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-sm1-bananapi-m2-pro.dtb
diff --git a/arch/arm64/boot/dts/amlogic/meson-s4-s905y4-xiaomi-soul.dts b/arch/arm64/boot/dts/amlogic/meson-s4-s905y4-xiaomi-soul.dts
new file mode 100644
index 0000000000000..a98c8ac2a8161
--- /dev/null
+++ b/arch/arm64/boot/dts/amlogic/meson-s4-s905y4-xiaomi-soul.dts
@@ -0,0 +1,172 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Copyright (c) 2026 David Lishchyshen <david@daika.dev>
+ */
+
+/dts-v1/;
+
+#include "meson-s4.dtsi"
+#include <dt-bindings/leds/common.h>
+
+/ {
+	model = "Xiaomi TV Stick 4K (soul)";
+	compatible = "xiaomi,soul", "amlogic,s905y4", "amlogic,s4";
+	interrupt-parent = <&gic>;
+	#address-cells = <2>;
+	#size-cells = <2>;
+
+	aliases {
+		mmc0 = &emmc;
+		serial0 = &uart_b;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	memory@0 {
+		device_type = "memory";
+		reg = <0x0 0x0 0x0 0x80000000>;
+	};
+
+	reserved-memory {
+		#address-cells = <2>;
+		#size-cells = <2>;
+		ranges;
+
+		/* 52 MiB reserved for ARM Trusted Firmware */
+		secmon_reserved: secmon@5000000 {
+			reg = <0x0 0x05000000 0x0 0x3400000>;
+			no-map;
+		};
+	};
+
+	led-controller {
+		compatible = "pwm-leds";
+
+		led-0 {
+			color = <LED_COLOR_ID_WHITE>;
+			function = LED_FUNCTION_STATUS;
+			default-state = "on";
+			max-brightness = <255>;
+			pwms = <&pwm_gh 0 5000000 0>;
+		};
+	};
+
+	main_5v: regulator-main-5v {
+		compatible = "regulator-fixed";
+		regulator-name = "5V";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		regulator-always-on;
+	};
+
+	vddao_3v3: regulator-vddao-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "VDDAO_3V3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		vin-supply = <&main_5v>;
+		regulator-always-on;
+	};
+
+	vddcpu: regulator-vddcpu {
+		compatible = "pwm-regulator";
+		regulator-name = "VDDCPU";
+		regulator-min-microvolt = <689000>;
+		regulator-max-microvolt = <1049000>;
+		pwm-supply = <&main_5v>;
+
+		pwms = <&pwm_ij 1 1500 0>;
+
+		regulator-boot-on;
+		regulator-always-on;
+
+		/* Voltage Duty-Cycle */
+		voltage-table = <1049000 0>,
+				<1039000 3>,
+				<1029000 6>,
+				<1019000 9>,
+				<1009000 12>,
+				<999000 14>,
+				<989000 17>,
+				<979000 20>,
+				<969000 23>,
+				<959000 26>,
+				<949000 29>,
+				<939000 31>,
+				<929000 34>,
+				<919000 37>,
+				<909000 40>,
+				<899000 43>,
+				<889000 45>,
+				<879000 48>,
+				<869000 51>,
+				<859000 54>,
+				<849000 56>,
+				<839000 59>,
+				<829000 62>,
+				<819000 65>,
+				<809000 68>,
+				<799000 70>,
+				<789000 73>,
+				<779000 76>,
+				<769000 79>,
+				<759000 81>,
+				<749000 84>,
+				<739000 87>,
+				<729000 89>,
+				<719000 92>,
+				<709000 95>,
+				<699000 98>,
+				<689000 100>;
+	};
+
+	vddio_ao1v8: regulator-vddio-ao1v8 {
+		compatible = "regulator-fixed";
+		regulator-name = "VDDIO_AO1V8";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+		vin-supply = <&vddao_3v3>;
+		regulator-always-on;
+	};
+};
+
+&emmc {
+	status = "okay";
+	pinctrl-0 = <&emmc_pins>, <&emmc_ds_pins>;
+	pinctrl-1 = <&emmc_clk_gate_pins>;
+	pinctrl-names = "default", "clk-gate";
+
+	bus-width = <8>;
+	cap-mmc-highspeed;
+	mmc-ddr-1_8v;
+	mmc-hs200-1_8v;
+	max-frequency = <200000000>;
+	non-removable;
+	disable-wp;
+
+	vmmc-supply = <&vddao_3v3>;
+	vqmmc-supply = <&vddio_ao1v8>;
+};
+
+&pwm_gh {
+	status = "okay";
+	pinctrl-0 = <&pwm_g_pins1>;
+	pinctrl-names = "default";
+};
+
+&pwm_ij {
+	status = "okay";
+	pinctrl-0 = <&pwm_j_pins>;
+	pinctrl-names = "default";
+};
+
+&saradc {
+	status = "okay";
+	vref-supply = <&vddio_ao1v8>;
+};
+
+&uart_b {
+	status = "okay";
+};
-- 
2.98.0


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
