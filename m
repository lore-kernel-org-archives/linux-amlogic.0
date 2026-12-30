Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C7D606A6AE
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 08:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d9WkGkAB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJeB+lC1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QC5b02KaBrKXTXXsoEJMfll1wxSXS0ycAlBeXKJCPZ4=; b=d9WkGkABaufOC2/LqWwmZgZx52
	QriMwmHRgzY8lZSI6CXi3YAabnMNuRA6706S0+c6HWeLJ/sij/vnagN/bzU/XpQDfU/tUCO13ws/w
	38DclYxMZv2Re0Zo66j2YmG6LeW2JiYcpTf3Os1nbRV4EJhPbwPNNKap6Y+qJGO8Xf+XGJOVZFCVW
	u1HyRCTGfuSYd4Le21FLTrLLvMio74OU90MI5RlO7N1lAc0uXcj41GVlfRwO71nBLIitQIGa10syb
	HlYr/uFXdh3wyiN4DcWIyWmkNf7vVRjzm2SqQIakqkgQCACTIR2rh13gt0OUfremtclzLA0j3MAt9
	aFHWUuEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xioyK-00000005CBh-43tm;
	Wed, 30 Dec 2026 08:23:48 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xioyH-00000005C8x-2Bn9
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 08:23:46 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso6242193f8f.1
        for <linux-amlogic@lists.infradead.org>; Wed, 30 Dec 2026 00:23:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619024; x=1799223824; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vqeQxEZP9168bs5IwELSzAQux0x05ln7jpKHzx3Lv2Q=;
        b=BJeB+lC1HqPL+Wz5mQe9AREYG26MDnJMHKycEbQeLgMIR7SNThHRP257QOLSzw/OTc
         DJ/Da0WBWSMJBAQW/nQg7ecbWHR1IIgFbraeT5eSh+n98E0Tmxy1+Vu6GwTovvkc31Ej
         syS6HiDPg1jreB/FjYAjyQy2H4x4Dzior6Qz0rGhC47i0C2Ci7WKNbsE68AdKDxZOCHM
         bpI7Kp+WpbDapE86DqYEUQ5weCoJueBYQl0kAkxkqbkkYa2wtUF2WK4w78eb8d79zex0
         tJJLK5ZxXrs0fjyURdSZeYTRVuEJgDEkgEqIVBCZ/CjodnbS5U6JUoLwaro2Y5cILs9n
         jULA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619024; x=1799223824;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vqeQxEZP9168bs5IwELSzAQux0x05ln7jpKHzx3Lv2Q=;
        b=wqeoBf6lB2iVbPeH3SHWs8loPIOA4YvoD2bLljJ0puFw6/Ctrad2oMXjd88Ncwo+v1
         j9Ab0KAO/c6nlgja0IxO86QjQMbERj2pUBo9K9WKr4JybFdZwJX0UKfjrqi+h0T2LQMb
         ItgNFxHSla+14iqVILgLjTSXywlwKdrcOVXa1nhC/Fqgi6Y3Sa/Si1GO5/aFiroCllxS
         FBF/RAtQQsU7h166p09qU4Uv44E2NzvSsriRRrvUezjX7e3wARwNQNtoHQBt+q07hmpc
         et8sZTGa5YwP3SaNSPGqTlizS5CptDk+lCFX2skdUBf3Ix/N7vuDV53GrbfKwYeBlPcZ
         RhrA==
X-Forwarded-Encrypted: i=1; AL+hErF7zzz0d/+1+ekGmgC+htzhKW+SaLc11W2NbURJhXz0y0FFyI8ilcwpW0USQCyMw5BqtZtQE6RwyMJgE6ly@lists.infradead.org
X-Gm-Message-State: AB4q+uGjQpsuN5JpOdonh5ocY72D8oLiebPuTY0pxSvuP3Fd86pmPwoO
	h/7o4/HoYY5xqrOFxuxh2hTxzgtpBIUgJeb6wOD0bbwNZFjWFsu0xv//
X-Gm-Gg: AZFdTZc4ZIalPT/96wnR+Z4oDsf4pl5ysQqhVs2FOwzMGaXiSB5AQenWGJc5OlNv6vH
	u6tfwBNVrwCw6Zu0JbAgidNfRsxX/B8L7i2WQQBOgWUokRS268Sssc40don8LMJfAeRkyhQDqst
	cyumSUsu53qPR57UnPqvg59git+X91g9YE1mg2Sx5gFksiTInavoWac/NQnfXVaAY8cGQAKb15w
	DwnAeGa3jFG6OqcRlisQIqRao0ZbXbgJu8wdPquXcO7Z5lD8E2INGnS0AK3qkO2f0lz2cRcIqwX
	Vl9bJIfxNQ+Xs/lEznOVpdfANa4DeOmQP3ngMtFsv5IOYANsyWIRnRo/X6zHPsl/UnKl3myN533
	XTbD7JgHxEVTlSNI3UykmHLWAcyPqwWdQWbBH01epqEkhkXSqZVwcnM1LCncrYCXZCclq8+OPqg
	n2o9dhw8Gae8J/SiHk0rSK6WKFPoxAG3o1awbKSOGT3GnZ2C+fqnBIQM445WiRty0NLA3PFlHfg
	WSIhx8OHlsCdcC3JU3SYVrERBIb8QYBidOwR0Dz2SFxGyzKBaD4SrP7UNJTdckiMdN3cL5Bfrcr
	jWrvOCz/oTprWJ3wjgSfar365j2vTdvmY/wP8vPBaIolkPae
X-Received: by 2002:a5d:5f88:0:b0:4aa:e105:381a with SMTP id ffacd0b85a97d-4f00e1d6a2emr41811992f8f.51.1798619023603;
        Wed, 30 Dec 2026 00:23:43 -0800 (PST)
Received: from [127.0.1.1] ([79.117.201.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm73305677f8f.40.2026.12.30.00.23.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:23:43 -0800 (PST)
From: Josema <jomadeto@gmail.com>
Date: Wed, 30 Dec 2026 09:23:28 +0100
Subject: [PATCH v5 1/3] dt-bindings: vendor-prefixes: add Magicsee
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261230-magicsee-c400-plus-v5-1-6e6472dd33ee@gmail.com>
References: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
In-Reply-To: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Josema <jomadeto@gmail.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_002345_599967_08576D31 
X-CRM114-Status: UNSURE (   6.91  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add vendor prefix for Magicsee Technology Co., Ltd., manufacturer of
the Magicsee C400 Plus TV box.

Signed-off-by: Josema <jomadeto@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..d50862e7e9bf 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1035,6 +1035,8 @@ patternProperties:
     description: M5Stack
   "^macnica,.*":
     description: Macnica Americas
+  "^magicsee,.*":
+    description: Magicsee Technology Co., Ltd.
   "^mantix,.*":
     description: Mantix Display Technology Co.,Ltd.
   "^mapleboard,.*":

-- 
2.98.0


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
