Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E15606A31A
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 07:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1vqWXv6o;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jPID65ZO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W8kVVOCECXM2KLtjJQ4+Ms+VzEHjtxPH5jipCmVUzFU=; b=1vqWXv6oVK8YEwxnHjPicChxqU
	8JUVqVQE6LiLIuGJa1UDl0eMUYIbfgtAUrV2KErHr/SY1Jw6VXUhH7tDQPoOxPI3ACQYcmqqzmHPC
	8KJQt6rSPx1lA68goKDainNkFhFVWCWOh0o74N5zmPokd+dXbwMSX4+CRnx4P8ufjF7MzTdmnM+tf
	Cge0hpiBiON0s60hBDQv3T7rV4SGsKHcxRP3Ni4b8BRyQlXyc4n5NpzKbMZKeNc4aOvB8d/0JMw9p
	fJLa9TMY69qN2wn1bN2vRUFXkgB76nSIbF78MfCU97Tfi2X8ZmhXTdL2l32Nve5h0sFYyBYAAi/XN
	VXcyE2Lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvST-0000000HakU-3coM;
	Fri, 11 Dec 2026 07:54:25 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvSL-0000000Haat-2ngs
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 07:54:20 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso2820845e9.2
        for <linux-amlogic@lists.infradead.org>; Thu, 10 Dec 2026 23:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796975656; x=1797580456; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cSP2vK2fsW9W6k0F3HJQVM4kL/jA+vK+TP42GrJKUnk=;
        b=jPID65ZONqJhRyYdDkZLoFVu4IQDG6oLGbX2No4I/7P9iCs9mxqV/RkiZ9xfjlNCWY
         PdqBgIJTACGmPY1ILWuzOE/t4Z+xohGiuxJrsvo7gzw0Y+9N9DsKfBD1i1PkDqu1Af1E
         /iubXWDxsfW8qmUIqCLSE9NZzB0nDFh5JonXM9LGLVaKSDNStqcIGMBoFzFDN6F1XxuP
         ZjMymyiFShjYu7crfrU3XfLylDrZqvTQrMqVTiDws0Sx/fDsH9KZgKn8vhzRW3G7QmUj
         MVeAs4YC6s6ktcbKT3f8mKGRd/njuwfm7HD41sO1EdumxhoCTAESBhzA3TgUcx0SdS3b
         l5Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975656; x=1797580456;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cSP2vK2fsW9W6k0F3HJQVM4kL/jA+vK+TP42GrJKUnk=;
        b=JfHZfmrUbrS+ZtQ4mgN0J9RQsq9OqriTiF4NoBtvhpZF0JZEgL5G5u+tswOsM24rTf
         ACFGCZxS8xNVSwbH0b8nePBw7flvtSTkPsckNW4PLCoMpUDoqbLlAIBjdTI8pFJY8Jzl
         1Ly5mym6BTwp3kk0WGTgQ3uDLqq1Td7K+8b7EsgmwZSHH1qEpg9YOQrAGArAEfIlzfmN
         B/BpVyoBehj5U9v3HFJz4B1ipdBBSF+fU5C3sa9PPkwjFn7+Be7xkAFNWPsfjs5+4olh
         2o314KWaTL1FblPqIWyPi7vFKSNTweAPx8pkTpjB+PIJ0m12yzsVLf6rZGXnEHHvndOC
         R18w==
X-Forwarded-Encrypted: i=1; AL+hErGmv82jw9IibxwpHdkdP/2NEkGTajOL44nhf/ZvvQsz5Qbus7knw3JFotaLthUzFui3LQyKeY/JkNiFEa8p@lists.infradead.org
X-Gm-Message-State: APuU4Z9NHO6LNJ477Pbakd71YtnBA5So6TJivEmkosp4Y+jjUTeDu5QD
	5N9oOXz4ebdr6MnopHR73fUOET5VbG9bzWSHKwT/EX+uIzw4lQz6HpPvfWF1uhc9iD8=
X-Gm-Gg: AZFdTZcQiRUbH1GHyqyMcJTiFAeRGoaAEpGXEyl3u9NdbntWnq5SliT93QILiRsZSk6
	kPWqeYyJnYp8K0Ts2rudUtzNclSUel+tbF/5h1xSGFvRQOQM5+egELs/PI/U9olwP7eyJS+Bd7P
	KU+yAuVyRwEV7oYGulLoB4w0CJBDxLxV1lRgUmhztT//K3KXB2XpN7+v4bha5r7X/gHoWvE7iUi
	bs1Wa1T3Aa1kBHQJOk+FOifD9EUAiXWI1xghyMxR+EBdbzpEUzXUfNlp78ZcZghLWElYdtEGFTe
	2veL/1sh00xV/4qXbLoAoYbggv7XEbhVwLa++QAaCw8SNPFxlmd+DppF9m2I7+tVFnpEQ0SyR/p
	VvNh0H/aiybydhXbuNIqewzZ/yNwfDc4MPYvLrS6kbnSnm/bBbdPTi5M9ZR0DaiCz/9HZJxVNNz
	MqKO4syQ55N8rQfbri+I1gt3e+qAiM0U11fSA+Li1qlw3SmBP2NQlgJeHAB+Q5rxNImcr7XywaE
	kamcJ+0rmIfKnHLOexFTFz9iw5cC9okNBIVQblLjs6pYQ/OWQOapo3eIpErlapeAoM9neIk2Ux0
	+t6BIf7OKmsvCuwS7K8pWNq5StC8KtrPlMGKzB4fZKX4yhaVCcdzJTSy5f5NsPKwrYHRT1xBH5b
	IwadjWYJROKhKceFYCgWnaOPt8Kf7wl9cO4lcPZKbGnvmy1Dr/okY
X-Received: by 2002:a05:600c:548d:b0:4a2:1a:a120 with SMTP id 5b1f17b1804b1-4bc279fdd45mr31758765e9.6.1796975655709;
        Thu, 10 Dec 2026 23:54:15 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0df60sm19566785e9.0.2026.12.10.23.54.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:54:15 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Fri, 11 Dec 2026 08:54:04 +0100
Subject: [PATCH v3 2/4] arm64: dts: amlogic: s7: add the PLL clock
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-upstream-s7-clk-dt-v3-2-3ec9796b557b@baylibre.com>
References: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
In-Reply-To: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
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
X-CRM114-CacheID: sfid-20261210_235417_941913_50A3616C 
X-CRM114-Status: UNSURE (   6.64  )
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
