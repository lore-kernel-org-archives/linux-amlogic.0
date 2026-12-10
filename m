Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C821C606A6A3
	for <linux-amlogic@archiver.kernel.org>; Thu, 10 Dec 2026 14:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DXkZB/qI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZZ+6kmCg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W8kVVOCECXM2KLtjJQ4+Ms+VzEHjtxPH5jipCmVUzFU=; b=DXkZB/qIsBDAVKM5pftmDHyqaX
	wgz30h81Z9wn07jAL7PZotsHBal5qjMki11G+/JDL7QSNdP6dIQq3aS1Byu2enxGiSF8o0mt4xkW3
	8HhQsCZkai8j4EOKv/HWBzOYsifVXhpsK4eASMjEUw42DW/EMjvNxBVLg0jsvcSneEy7QJThgfT0x
	jUaJ5dh0nFPyd62JvBzImYeakHWmTXNAY0svP5mNcgdLg3wA+LNVYQaeoISzWY7srlQXJ37R0gIhU
	/8mn2FHH+uyOcKcOVjAS9Fs8mGfkjsO3ukrFZUbHlGsd2CFtb7VpjOGnbuYJZeU/AxUJNupf0YeYI
	6KR2XSPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfbw-0000000FdgQ-1LY6;
	Thu, 10 Dec 2026 14:59:08 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfbh-0000000FdEU-1l2D
	for linux-amlogic@lists.infradead.org;
	Thu, 10 Dec 2026 14:59:03 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso2387455e9.2
        for <linux-amlogic@lists.infradead.org>; Thu, 10 Dec 2026 06:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796914729; x=1797519529; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cSP2vK2fsW9W6k0F3HJQVM4kL/jA+vK+TP42GrJKUnk=;
        b=ZZ+6kmCgTJptZ2wu7H177IOs95Ys7oHy6GwkX4jNzaZZVjRsOVDU+FlL/C2ES/aVUm
         vTDxrZ1ZyPQXetUNhw3vY+sTP/zLnXJcanNVzM5MQijNOPuKajLCsnO6qX3fbjZihZAF
         1jyKLSQxPXi+xYbKq+SX3UDm0hlr3py9Le0xPO5Gx6EqGia2IGArV4cIyrMdIyKTd/l7
         8j729Orix3J8a9XbiJh0iSj62115hH3fHv0kY9EmbUVvIMv4iDAo+ogVujN8CfPrOlcw
         HJJdA9mZcP5sAwvvvzzEIE5fOdMDMtoDY2RJI21i5nZe0fodY9vmmjZ0hWHDA0lhzrKT
         xLrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914729; x=1797519529;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cSP2vK2fsW9W6k0F3HJQVM4kL/jA+vK+TP42GrJKUnk=;
        b=thB9lLJm6bRmkvFKpAbe8sThILjc55wn56inAX/MDCblMUjjYn5C1F9JglUg1LZNg5
         qgTeXVKwpcztaNMjDcahbtWk4kTGgHDQmlSBWYv5tACBQUe4Y4szuODct4X5TLk8KmLP
         PBtwih+Ujomu2Wt6pDnsmsQluhPA2elkWOSKCvq2tboZVAU6EivbgIdtFiH1CRrcM8Ph
         w4v/0XrvTYXeMtrL7qLRNJHNvlwhRfRT1JCfJn8MW0iCjPr7si6Yr3YrKKA4ODja65Uc
         x8tyu1fIFIM4K79I/p1zrWZNLWogFwS+KL7dA1aTy/JxUiIeA+fywM1rtvV5fSHdwV9Z
         xtLg==
X-Forwarded-Encrypted: i=1; AL+hErEN66kggo8g8KNycMikVqSJy4cz5hFfJHCqLY1Q8PX50PODZCe4sMh1Tiw5iTCgc7f6S8g+XgaDkLTuvX1x@lists.infradead.org
X-Gm-Message-State: APuU4Z/miAjqAQuX7BB4A7W+WYUrmVLLRR4NWXBhDJ/8GbHfeNF9/Bre
	ZtTtYYa27xR7nq2yhz2xa4G6LA2WvbdxrMZ9+59muFPQhGnT+NECq1/CsvaAmDOt4D4=
X-Gm-Gg: AZFdTZejFgo8ZkQ7xMhncqE43jh5mPIsPXQSzKPKtWhSzRXEwouY3O85rOMXUpcYWYW
	iLtsOuLitQPYKTUQ4hvuk2iTkbxUjErF8PEsNfifscumxaYT7ZzXK/mqijEbgHZ/L1A8KswbC70
	X1hKs/NbGga+7Vm9lVRQag9BslcxID18BIuthEwpt1W2CxA15dyvFgRPC7IWKld21IdHWvTVLd2
	AsaudWYsOXq5W5n/OJJ7tRuRhN/0PCe/uxBXBsYwmRgRyTmA614IcVRkLN+X17GcOIrf4aeUMTH
	TF0T0dehvQrClUmU8jS78jBO5J3WVNcqwPIw6JtMovZdf87jGZLEx1kuHS8vGktethuHZP1nBbe
	hnU4N8VGsJdUEtfA2l8g95+Yb//pgghBbJ0JQgjoYppT0pU6uMw5mDXHrVD/sDUTku1mYpfhk/r
	WOL/bncQlvkl9vmDGu2r0wnDLJKopPp590WP497D6ww4eGnt0ZOnLz87IzITysZ6zJLoOfpTrsA
	tuLBUmme3A0eChzZXvAnUkg3jvvvzDaT4NXtwVvYSTEf1PLSPOIoxqyZvt27x/LPGYgfLz/HDqN
	B0OoKNWhE5let/szTdCDqHp0hqVl8nM0tuMMBlSZrDFvH0AJJ2QUbEvT6Lnwg1LHCA826+K7nD1
	7LEsLVnFDFXp5senaKpKgLWIzlf1XcgGJJV9k
X-Received: by 2002:a05:600c:4694:b0:4bb:ac6c:de67 with SMTP id 5b1f17b1804b1-4bc0ed24d49mr116870415e9.14.1796914728944;
        Thu, 10 Dec 2026 06:58:48 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm13578901f8f.45.2026.12.10.06.58.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:58:48 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Thu, 10 Dec 2026 15:58:38 +0100
Subject: [PATCH v2 2/3] arm64: dts: amlogic: s7: add the PLL clock
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-upstream-s7-clk-dt-v2-2-1b6840d5905d@baylibre.com>
References: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
In-Reply-To: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_065853_487693_533C0EF0 
X-CRM114-Status: UNSURE (   6.85  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the PLL clock controller of the Amlogic S7 SoC family. The fixed,
GP0, HIFI0 and HIFI1 PLLs share one SCMI reference clock; the HDMI PLL
has its own.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
index 69dec312e7d6..79bfa03ced9d 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
@@ -7,6 +7,7 @@
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/pinctrl/amlogic,pinctrl.h>
+#include <dt-bindings/clock/amlogic,s7-pll-clkc.h>
 #include <dt-bindings/power/amlogic,s7-pwrc.h>
 #include "amlogic-s7-scmi-clk.h"
 
@@ -161,6 +162,22 @@ apb: bus@fe000000 {
 			#size-cells = <2>;
 			ranges = <0x0 0x0 0x0 0xfe000000 0x0 0x480000>;
 
+			clkc_pll: clock-controller@8000 {
+				compatible = "amlogic,s7-pll-clkc";
+				reg = <0x0 0x8000 0x0 0x1e8>;
+				#clock-cells = <1>;
+				clocks = <&scmi_clk CLKID_SCMI_TOP_PLL_OSC>,
+					 <&scmi_clk CLKID_SCMI_TOP_PLL_OSC>,
+					 <&scmi_clk CLKID_SCMI_TOP_PLL_OSC>,
+					 <&scmi_clk CLKID_SCMI_TOP_PLL_OSC>,
+					 <&scmi_clk CLKID_SCMI_HDMI_PLL_OSC>;
+				clock-names = "fix",
+					      "gp0",
+					      "hifi0",
+					      "hifi1",
+					      "hdmi";
+			};
+
 			uart_b: serial@7a000 {
 				compatible = "amlogic,s7-uart",
 					     "amlogic,meson-s4-uart";

-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
