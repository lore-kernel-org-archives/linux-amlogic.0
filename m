Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFBF4606A684
	for <linux-amlogic@archiver.kernel.org>; Tue, 29 Dec 2026 11:44:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CwIOF3C/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cFJnkd52
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Tip3txHzYD0PU78OxEWcXLMHUMYfagpElniTgMulNF0=; b=CwIOF3C/nP2/YpeeDTf49lrTy+
	XGeR2X3JmKN1pGpyCMQmg6Pt5WrtZ+qKRqAjENRyBPkyRtkklKsJmayoHn1n5wFkOEnmyNsj58Eb+
	IIKeV1QgKnGzUBauzyyPPkP+PQVD2/vP2YojXlFLaYRz+V8tfr89nIPxjDzoPB7NBzq65XkfNvSxm
	04u0XLnjWlYtYafAb/mvBL91/cl13Yeu2FwefBkdUZyhu6UMB5nNnvC6jdaDW5T0h1ja7mz41IReJ
	xzCJNuxLslBkPYV0y+4ZZkRbw9bcSTa+hIeuEWVaOzTqJYi/W4f271ElNQZTc6pRCFIH2cxM5cMBd
	1QN/1PIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVci-00000003sHr-2kv0;
	Tue, 29 Dec 2026 11:44:12 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVcf-00000003sEm-46Aa
	for linux-amlogic@lists.infradead.org;
	Tue, 29 Dec 2026 11:44:12 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so42689565e9.2
        for <linux-amlogic@lists.infradead.org>; Tue, 29 Dec 2026 03:44:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798544648; x=1799149448; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PaQBBg1MQp9A/Uso+aNtFqHLMTxW3qpA8+XQaxNyPnU=;
        b=cFJnkd52b/I0RK23doagZuyCA1wMztdUTgkfqh8jd6SKLuyMvpxNdroAqBu+lFZ8wq
         NYQQojnTbI1wU5Kpwi9Or2kG2lB7L7K/3NkWNPX6bOnd8UW9R3U2H/ubYIbT97pnK2xf
         B5NFcGiFjaj9vKwe7geK/B1SqcaLdVELVEe/LGkfRco9VT9TH5oNo3WYrQXa1mEghRQK
         b8IJvNL/bHSk2GZ6y7752E4igTwiU4yCP9Jt05aK7pMwI8Ku+/j/ywqUMuLjwR45wYRm
         IL1i5wOre6+Na9wlXJrJhNUnZieiRcRu61Pbt+iSCmXBpRiFfkA8hX/q4TFLaDq3f7s/
         4KyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544648; x=1799149448;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PaQBBg1MQp9A/Uso+aNtFqHLMTxW3qpA8+XQaxNyPnU=;
        b=tAOOzsN9o/kp3yvGXrJZCJP+Otwvg8r+i02HXioNTeuesUsSS2BZM65Jsj3k+evAii
         WIFxuhRJFRS9vrt5cicoOW0/eUlx4A7oixM3Rc5EjATpYWtrmTv9a/LjBG/fbaFMtgAc
         WCW08tbhm4wGjAi9WLMXuRhY1wiPMax1emdD18MkVBGsnj3l+xo3FN5O9RIK4EPETri3
         nWYqzc0sZdtTWgDaMgb3v5Q4ZN7Lwdn5lwyug8Z1GmKu49tD6b3D27yV1Qq/dB9eCkTw
         koyEE8EztE2e3alLpQCYO7BWm97I2fGjQjXDJk5nmqnyZZ4nJWuWe8Ek9dYa7DrBcM2R
         Jzhg==
X-Forwarded-Encrypted: i=1; AL+hErFXFLsC5CxLYnkyyPpYzHM7M8XACnqrEnme+YR9ptZivWwtSY6ZAHTKUB3iEMhGrO+ET/ZeT6Mjj3o7ykst@lists.infradead.org
X-Gm-Message-State: AB4q+uGxqijJJKD4vaGRRjGddQPrY1YiB/aqf5n+iiQgC3GbsrNIbv/q
	gGk3Ee/VhlW6KXNHZUyu5FPKDz6sCJUHj2LTR+yojZYmgDAcz5SLoGGiHGDjGYW0CXVWZ2QHMmo
	6NayfNAA=
X-Gm-Gg: AZFdTZdofLx270aeyiQ9Yc0NMJqjdfGgyoWsyTdQLxUShebUmk856xCNwRNVYdu1AQu
	yrNem5tqrq87CQ+f0bSoB9K80S4SkLqhSwmi9O+mM1f5oQ2LSjrqW4E5F/GkYQ0szLR6NUzvLDC
	zruU2CCmwBe9djujpn4NWy+Jk1LD18Z2dBWX1ETZLyYvlu2v2Z38GDPvygs+/2cZo18QOJDdxyl
	mEcV4AhZaMwajNaf4O0dMWzyp2L8lFuctwq7FBqmncuv/8ZfS97eGyMgrTeEeWGPwr441w2oCvr
	1/O1wSOfBAUMFQ3SGXKbTZWhmkSfx+dHztbMun0Zi1XyeWgdMi04pMpt0rrySjtUd/KLO7g9AYM
	B1cTjEZbLnKzTHWE1MuRw99vyiBU70phFZs76gzpmKHbh/dZChFpIWpBipQLmPOQoqbMENs6/ER
	upxVE5TX2/gTsw11EjWChG/t9mvakwqFIIycl1XhTIHUFLkvFnWqzSMzUxEO8wMRWr/fqDIzMro
	DBWtOZMFQIXBBMVoVTnY1deHEZTSeN1o5UEG20YXy8DsVy8oLIOtjIdVH13WjSfBsqS6yda0Tjp
	B79PSfwJMhzPGahMCpm5oaVnD3/xB2sHHKg58i4zHgtW0iQ4VVwEYhl8ZYDDhLauA8mU3DjiIK5
	Xo1Hf3UG+Gz9XXJtoHtJliePJ1+rqWoWU7+chiVTweNvVrYmdOIikAY7DDPJZVgQF0XbXM0QXtY
	1c+eE=
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr367302685e9.24.1798544647839;
        Tue, 29 Dec 2026 03:44:07 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm775495545e9.9.2026.12.29.03.44.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:44:07 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Tue, 29 Dec 2026 12:44:04 +0100
Subject: [PATCH 1/2] dt-bindings: clock: meson: Add S7 audio clock
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261229-s7-audio-clk-v1-1-3e46e97f5e82@baylibre.com>
References: <20261229-s7-audio-clk-v1-0-3e46e97f5e82@baylibre.com>
In-Reply-To: <20261229-s7-audio-clk-v1-0-3e46e97f5e82@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Chuan Liu <chuan.liu@amlogic.com>, Jian Hu <jian.hu@amlogic.com>, 
 Jiebing Chen <jiebing.chen@amlogic.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_034410_040348_F090646E 
X-CRM114-Status: UNSURE (   8.53  )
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The S7 audio clock controller derives from the S4 one, but it has no
PDM, eARC RX or audio top clock selection, so it can't use the S4
compatible.

Add a compatible for it. Like on S4, the controller sits in a power
domain and provides resets.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml b/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml
index 75ddaf8d8091..a1b32c20c209 100644
--- a/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml
+++ b/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml
@@ -21,6 +21,7 @@ properties:
       - amlogic,axg-audio-clkc
       - amlogic,g12a-audio-clkc
       - amlogic,s4-audio-clkc
+      - amlogic,s7-audio-clkc
       - amlogic,sm1-audio-clkc
 
   '#clock-cells':
@@ -120,6 +121,7 @@ allOf:
             enum:
               - amlogic,g12a-audio-clkc
               - amlogic,s4-audio-clkc
+              - amlogic,s7-audio-clkc
               - amlogic,sm1-audio-clkc
     then:
       required:
@@ -133,6 +135,7 @@ allOf:
           contains:
             enum:
               - amlogic,s4-audio-clkc
+              - amlogic,s7-audio-clkc
     then:
       required:
         - power-domains

-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
