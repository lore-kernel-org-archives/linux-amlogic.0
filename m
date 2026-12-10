Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D38F760A2606
	for <linux-amlogic@archiver.kernel.org>; Thu, 10 Dec 2026 14:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g7/vHgPd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=M7fPZW6o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QySHUk0Wtt+AbIY4qW3+RvvGaLco+8n+cQnoV05VHFo=; b=g7/vHgPd2sQRD3se/zMnODpWLo
	aeaGeufFcaL4XKitOqkADQjZtO23a2u7k82dYvWWv/5/czMyCuGguBTQtiVRdZOUmusukfWpZbMIG
	VCm5eqSn+dUepUpq8zRDIFM3WwEIpr0h+ULuvI8p5++JGU9FfNAhoMFLQkzMCcl52q+jsc8XYSead
	YVEsuaMq+VT/ndTn97H2dOx7VEbCdVB/1GdBSdxXzo1KkYcOLvkOUODUSlB9eeK//VLBSxOd77HZJ
	euuQB8zWqSm/8Oi5OjuPVT6Ezvub/XUqg5B5i15C/6rzN1Wh5JlhzzzLL5VlS9FD4/o5NQR2OlIxR
	wm5k54hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfbw-0000000Fdgp-1vlI;
	Thu, 10 Dec 2026 14:59:08 +0000
Received: from mail-wr1-f51.google.com ([209.85.221.51])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfbh-0000000FdGs-3RkU
	for linux-amlogic@lists.infradead.org;
	Thu, 10 Dec 2026 14:59:05 +0000
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so686818f8f.3
        for <linux-amlogic@lists.infradead.org>; Thu, 10 Dec 2026 06:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796914730; x=1797519530; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7hr89yFt6FZZjkvgQiBg+Hojrtk5HapYcLmpFXVj2XM=;
        b=M7fPZW6oaEp1UNL+fnSCIHB0hlLEtcM5QvhAIlLQ+OoM6mnrZxp65POCK1u0VE0SpB
         0SOLO5axk01lAespCZiIPgdjFy7fa35qhupX/ym//RaNejq37YWwfKjDlmY2LM0TYTTP
         p00DzFmQF94Nh5pR3zmvQqkt7TnfK7FbpF6eDo5jURx/buvg41aJRUROlxI4naH9VEdQ
         KMM+5rx4CZMrH/9eb+47N3jnBH3ICuvYFm88ou/MRL5CrPakAyFrgSLVc8Z9wO1l2RGB
         yLF9c9AVBOCyfZV3j5prxQpEK4Gfr5rA8mI2OqbBU0dkmOtNUaQPbGWidv78rmwCAgDy
         S0iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914730; x=1797519530;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7hr89yFt6FZZjkvgQiBg+Hojrtk5HapYcLmpFXVj2XM=;
        b=xaWZyQWUb/DmyOPfXbwuKhv8oPU9uWGf8Z+O7umQxhf1KreNh42HkqMaIxFCp+DmQz
         b0SiQecTz/o1raOHIqg/LBuKuVo4K+fOzfRlB7VoO//hGeTXOFEr8atZWHShpXNzPRX0
         FpT3zC6Joc1J5YPhvnw5Q24tUIbo7EbIU74pDdji58b6NwQPh7dhPaEQRTP/e0oFsXVG
         YkSa/4tzq9qSX0yGSFJIET69i7We/FhXtK2TiUD0gJOF2zx9E86B+BS33ZFAfz02NFRG
         HXyXGhAlw6yNM2yKtizLKFm/ws2C0IHiYynOw1U+UNjkDYIG4RzTjZPuT6SatEpHSbru
         b49Q==
X-Forwarded-Encrypted: i=1; AL+hErHcmhPPr29hG2wBdP0PEjA/UiFPL91KfMbJZyNpxgTGM9EwLHRIJXVA0plHn2E001bvGa5Q18GTZw1WI9fB@lists.infradead.org
X-Gm-Message-State: AB4q+uFu3e3rT8L+ApHq5raGcuWKDcblunQv72kx3yhUsBZpo8Uf6tcQ
	FsdXe+DJSZTrWk3fP0e32AQc0EUT6HR3YQebvWxHECgeYTGoRY26yUUZD3tcJvy2cWA=
X-Gm-Gg: AZFdTZdBT1y88Mf19WbAatg2glGrUPxM6n/vPwsudb3+qiYaym2zncvq92X16P7CzHF
	lSnwaTW+JJwUchM+CWQbG4LktRinCDQMFR1AtkHKBIXoon682EXSwP2yNq4M6JqFwzWRBJuxyt/
	oYFxQWhHfMV4Gy+wPi34NdHyRBH1IbRSzmmBbwToXqw9xUYdhhLDTkJ4sEAH8NbG5Drcy+oNkLW
	V6RUt39/vyZgZsT4KBg6DdXJApwM2sADRyI5bQCIvY2JYNKuaHbbt+DZ28lrJpg13SEs1Qpi3e/
	DpjLTgV1eLjcnZxWQ1R8xs4eNPEIVTUMvpDCA0snwjegvVoMLsH0WS4rW6qUMAHG5jDH0nR1gXW
	AblhyT5lWDyBjDAA7J2EoRalCOmqchBWChzCS2rSecckufA9rMiXgwz7UOGdM7WD+8IteV7uYkq
	ulSWasogglFBEl/9y3mWgk23oNVWdwNh+NdE0bAKF4hnA1Tc3OCcFFsoCIXhofwMu1Lj9FT5Asy
	Ae+PnYBioBnK0YS2rqU45DG1QHhxfF7OGpemtYORCVkqTTScZ3C8uZm09lbHgc2PduofmRRXkrX
	rHw6TqAJC6oZxTlSj/dLVfGu/ycBkcnRO1ssFcDv8pL9RbZInr2gsQKh5F0PQZe+IP+CCeDxOkG
	G9j8x824Z0YEHBxFVB4s5dfdGNsDzIFrkMdke
X-Received: by 2002:a5d:5d0f:0:b0:4d3:82e4:74b9 with SMTP id ffacd0b85a97d-4e04940be3dmr10978814f8f.39.1796914729943;
        Thu, 10 Dec 2026 06:58:49 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm13578901f8f.45.2026.12.10.06.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:58:49 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Thu, 10 Dec 2026 15:58:39 +0100
Subject: [PATCH v2 3/3] arm64: dts: amlogic: s7: add the peripherals clock
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-upstream-s7-clk-dt-v2-3-1b6840d5905d@baylibre.com>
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
X-CRM114-CacheID: sfid-20261210_065853_933985_FB368CBC 
X-CRM114-Status: UNSURE (   6.76  )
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

Add the peripherals clock controller of the Amlogic S7 SoC family.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi | 34 +++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
index 79bfa03ced9d..d692b77acd32 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
@@ -162,6 +162,40 @@ apb: bus@fe000000 {
 			#size-cells = <2>;
 			ranges = <0x0 0x0 0x0 0xfe000000 0x0 0x480000>;
 
+			clkc_periphs: clock-controller@0 {
+				compatible = "amlogic,s7-peripherals-clkc";
+				reg = <0x0 0x0 0x0 0x49c>;
+				#clock-cells = <1>;
+				clocks = <&clkc_pll CLKID_FCLK_DIV2>,
+					 <&clkc_pll CLKID_FCLK_DIV2P5>,
+					 <&clkc_pll CLKID_FCLK_DIV3>,
+					 <&clkc_pll CLKID_FCLK_DIV4>,
+					 <&clkc_pll CLKID_FCLK_DIV5>,
+					 <&clkc_pll CLKID_FCLK_DIV7>,
+					 <&clkc_pll CLKID_HIFI0_PLL>,
+					 <&clkc_pll CLKID_GP0_PLL>,
+					 <&clkc_pll CLKID_HIFI1_PLL>,
+					 <&scmi_clk CLKID_SCMI_GP1_PLL>,
+					 <&clkc_pll CLKID_HDMI_PLL>,
+					 <&clkc_pll CLKID_HDMI_PLL_PIX>,
+					 <&xtal>,
+					 <&scmi_clk CLKID_SCMI_ACLKM>;
+				clock-names = "fclk_div2",
+					      "fclk_div2p5",
+					      "fclk_div3",
+					      "fclk_div4",
+					      "fclk_div5",
+					      "fclk_div7",
+					      "hifi0_pll",
+					      "gp0_pll",
+					      "hifi1_pll",
+					      "gp1_pll",
+					      "hdmi_pll",
+					      "vid_pix",
+					      "xtal",
+					      "axi_frcpu";
+			};
+
 			clkc_pll: clock-controller@8000 {
 				compatible = "amlogic,s7-pll-clkc";
 				reg = <0x0 0x8000 0x0 0x1e8>;

-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
