Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBD62606A31A
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 07:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hjSg1gGa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LIAd1tHv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=T9PeGtrLPJNU7lfcGN/lysYzWf8zOha6BTpz4GuB9LY=; b=hjSg1gGa7m5QzlR7tks6SBU61R
	fDv9kCC/glIAZm+1xZCiI/fe7Y1Sthe/oz/6KBq4ZXsxBeAPNXohSamrJ4dyU2rUB/MTHtT19j/u1
	i+yGcZWjtm1vIAUqJ0RPoIw6DZfjpmqqGWNrDAS6yk56IAoPwdYCbbRH2kLE9F9DpVZ8gagOXEYQy
	iTwOk1i+qq3CXnG6O929DzE84L/cPMT8s/yXEiyb6ujF+TM9yGN6eMr32zACaDKb79mYK0d0mmRdV
	ctdgXp82xabhR1cgk24DQaLTdvC74TkFsBU54zOlGfeABsdr56WLQ6z87qlH5GDlQi8CNJ5WGHMyQ
	xBqmFWGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvSd-0000000Hauc-1OCG;
	Fri, 11 Dec 2026 07:54:35 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvSP-0000000Haef-2Dx2
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 07:54:24 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so4806295e9.0
        for <linux-amlogic@lists.infradead.org>; Thu, 10 Dec 2026 23:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796975659; x=1797580459; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZvW3cqcyjubruVc0q+AvwBiFgwWZdhKEG4RzwQZKjnI=;
        b=LIAd1tHvqt+oNWP5ttEut+0mvvYW2sRKAE/Kgk/x1dLJY5/Jsrj+yoEfglx55RoHUR
         oz9jz5vRp5bKQ4n0cM8+HWqSEHGkNJWTYX0GmAkybNoALKYnqoQrEiuBfpo1E7lUXu9a
         CKrCq3NZlwMBEuG/D5vfGZnrlOaom0JKqFlIV2li0GD4EpiiBpMbAmwlPRMg57PYN1tN
         KKMY4LLlHOh9x6i5l58h4Yr9KiAQeE+KAHbAsKIC4r8mlfq4/b4yxi1NmuDY/rROtpWl
         mDA932laPjrsWzb0BPE709Vq8Uo5D+FmbO5/F6eBjksiSNymxkt9LtW6eFcUG14/sIjG
         LRag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975659; x=1797580459;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZvW3cqcyjubruVc0q+AvwBiFgwWZdhKEG4RzwQZKjnI=;
        b=UZZTGZ0wFcdiZv+1Q5HB2bDxe1NCd40xgZhpnzIHRpd6HKCEZJ6aHIvd6BeNOOCBlh
         L6Sx+Tb08JjgWy0qoQ2UAM2bPoTMuKLnWR3Rvz5X/bKeR6mJOFkwkt0zDtCVimVay/YV
         eHBRYy7tBCV7IUxJrOaMgIyTD38SKSOvKS5XcpamwTto7aceZKNyP4bx94is4AE7WY49
         kvjUvlEXBzWrEI5ShbIIVJPk3yC8YTVt1r7BKesDgRnZQ5jeTAciI54AStIswpcXqG77
         1SL4pocYQC+oh6qjoouekZaYvIdxZ1lXN9y3JR5Ndw44tZPbATViKVFKka/J4ezJb6kg
         tYUQ==
X-Forwarded-Encrypted: i=1; AL+hErEp4/TctLSKp/02wy3EpGidSa8wSGP4z98S8zi8eFj2nb0SSjNoMjwB2IZNGSc4zn/EEa7zIiuL493ordI3@lists.infradead.org
X-Gm-Message-State: APuU4Z+l4ORxAZI6B5BlWDTEYnUus0YJomCWykLZZgvX3L6IyqqU2wLB
	ZR6lXXbMlyDnfoGcckvykw287NA+xaykLGLC5UzVF0UXjr0wp+KLoZYvl6BBo82tWLk=
X-Gm-Gg: AZFdTZeaeocYTtdGPrZQQIBiYV4yzZq+UVjr4B6l5VxbQZ6Lbs9IB1AYsE3Iw/8tqWV
	Wizvqk9Uq7y8BA6Xwlp1SLGuAkV+R+Y73ABocUYQ1W3zV99glWZKdJsdEZSPHPY4X++Ig2ZXcj/
	WAA6n95Rha8xJTcm40UDzuyR/dhhC7G32Qy2xS7qWhDFrPVHBneGa5Hd3OHXkhAnf05ZSwKhBwC
	wQ19FShZyxXXPGZh7CMhfB6lqlyV7hcMaQR6BL3nwWZW4Cq3MqY2xikl2U6AGwTfs03qApHhu6t
	NQEg1hIZK9cWEQIlZBGfasMnZrcTv7S+P8fqIgH54wDsBVxM+4puw5N8Q6m6RbDH3g37cbMu1eV
	HkBoOzoQtOFkaNzz0yM4og7HAlN1McVH0uQSMlaU1RblHDQbB2PP8tuAcNmCbkF+bO8KZiz9rK2
	zvsKIil96sNi0kZaVeZ0HNoLqKj9aPkS6oQOvG33xZV2GHHxZhieIgLK0QolD+PYz02MqYEp7x1
	WCib9LFCrvJpSFDfFZPuP8J0HcDZyXjNs6blSQm7/PpuV0xyxJCs2MZwal0hlPQcglYcpwNksJe
	ysc+zcOB3C4bYE8sdqtIeCURpxTTXqdonnQfoogNqJt9q93vbDSDrW88IQbzv3n+7vcKPOAMYEd
	qxF27Y/N34uzc5AetdwY8HDKTsoooGOg=
X-Received: by 2002:a05:600c:3b1f:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bc27a3f11emr30387295e9.28.1796975659620;
        Thu, 10 Dec 2026 23:54:19 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0df60sm19566785e9.0.2026.12.10.23.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:54:18 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Fri, 11 Dec 2026 08:54:06 +0100
Subject: [PATCH v3 4/4] arm64: dts: amlogic: s7: use the real UART B pclk
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-upstream-s7-clk-dt-v3-4-3ec9796b557b@baylibre.com>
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
X-CRM114-CacheID: sfid-20261210_235421_612520_C3FB395C 
X-CRM114-Status: UNSURE (   9.09  )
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

uart_b lists the crystal for all three of its clocks because the S7
clock controllers were not described when it was added.

Point its pclk to CLKID_SYS_UART_B, so the UART holds its bus clock
gate instead of leaving it without a user.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
index d692b77acd32..80ab60c0eca1 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
@@ -7,6 +7,7 @@
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/pinctrl/amlogic,pinctrl.h>
+#include <dt-bindings/clock/amlogic,s7-peripherals-clkc.h>
 #include <dt-bindings/clock/amlogic,s7-pll-clkc.h>
 #include <dt-bindings/power/amlogic,s7-pwrc.h>
 #include "amlogic-s7-scmi-clk.h"
@@ -217,7 +218,7 @@ uart_b: serial@7a000 {
 					     "amlogic,meson-s4-uart";
 				reg = <0x0 0x7a000 0x0 0x18>;
 				interrupts = <GIC_SPI 169 IRQ_TYPE_EDGE_RISING>;
-				clocks = <&xtal>, <&xtal>, <&xtal>;
+				clocks = <&xtal>, <&clkc_periphs CLKID_SYS_UART_B>, <&xtal>;
 				clock-names = "xtal", "pclk", "baud";
 				status = "disabled";
 			};

-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
