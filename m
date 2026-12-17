Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB945606A334
	for <linux-amlogic@archiver.kernel.org>; Thu, 17 Dec 2026 10:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YMar5BQO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ppP3Ie5Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wtLOyP+H+Fam5cb11XijXBRBvtAfkN02wVLLec2Fij8=; b=YMar5BQOIiSQ19VNoYgjA6+3Iw
	diXRss9YODTWfxEN7a729xhaRPNAWhA4GYXYSKJZorADPFh4CmplxsHBZrW96naY79cD9JSU8mKvY
	OPBgJhsseaKS4yx8DSV8Mn1G+fjPQsEW4Y36GnW2809wWDAZi11ACmp61DQa2CJjlw19quHd+q7VN
	xqF1Bd4VDd5sZvMZUxGIO6D77okN2kqRV1cASnyrTsOm9vwQnnuc5Hql4tSeGW8ldaXugNa2H/WON
	J7usI7VPjRuE4aYqkH8egiPH7jbgBhXSKQnakxti8PmDiJ6I8epA7nfjnp+cM5BHnlpNje/0SMyoX
	tyi1iU+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe972-0000000GTdg-3YjU;
	Thu, 17 Dec 2026 10:53:28 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe96p-0000000GTVt-2pFQ
	for linux-amlogic@lists.infradead.org;
	Thu, 17 Dec 2026 10:53:17 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so6352895e9.1
        for <linux-amlogic@lists.infradead.org>; Thu, 17 Dec 2026 02:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797504794; x=1798109594; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iM/wDN3pgF0BnnD7AISE+yuzxMbjc6dzmNpUefMOQ30=;
        b=ppP3Ie5Q8LVKFw1jpGrGZLlGz2KUKFq4lGaVJQpMdLOcWAK2Hxt6kCGGddjAnXWopQ
         +7M2bamwzq47BBDYuaHEoH40T2cSbgLie+wODsXgmm2XdqG/EKF2jotMtn41rTELOM6v
         S0EHLM1hgogl94ypHLWdfcoDAKLfHU7seAs30VqFS5IvO2HeqZtAefjfg/dxdyhGcasA
         QKucBZCw7Qs0Sd0OSIh+wPTD5igLNyPTY8KA+mYT1lB7VbaAqqtTqw/oHjaQvqU5Yyld
         uF03x922T7cjbhbwe40jyWOqiKJNd7H0b9oRgZi86uWrRuKjPUoDMABuNKapICiEtU9+
         CY2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504794; x=1798109594;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iM/wDN3pgF0BnnD7AISE+yuzxMbjc6dzmNpUefMOQ30=;
        b=FTNf/A8p6WsBKmyDFpfFws+ayulZxJqc2TqUyNt2PkTfMLGynPLl0kBfGHtKVAaP6X
         Gbq2dmVy6xpVXN9WN+avql9rjzqkhvOM9bU5jUFK8xRi8uovMn2KIVFoULDPhTnPuuUK
         Mlbtr1pX8JGAFIPaTpkII706xB+oO2ujZZPeKI4ilPJBNaZZIkZNOLObwHn/PrlRbJoF
         TFdEPSEsrJ3A2Uv2MLCzPZrBd1ImOv60TUan7sh8Xn9nup5iDNpsmL7fDZsfSxcBN0lU
         IVPXDyJdOt5tFGtsOlPf04nQWdMeUvV11f8lxLQSgqMdD/xYbw4K32DxjlstA0sv4+Ce
         m7Bw==
X-Forwarded-Encrypted: i=1; AL+hErFiLlXKH2fjIGyJdnYM4uObuWMSe75sb7CXNKyc052rPJ1MDfmiYuARuPKQJ+jZKTf823qYJi00GElYlX2u@lists.infradead.org
X-Gm-Message-State: AB4q+uEMMmc8v3tyGfnaBZXnO0GMfa0vVjTZgXZoGEsByszyzmKrSZIy
	1G78ewVB6P7OBdH3Z5cNwUKPvX8/WU8KTO/FBOSn5S/IF9jfemah8o4oLBarXQ+CPv8=
X-Gm-Gg: AZFdTZdeLW+UIrvGVFyx+FTrWRvnyf1KN+KY+ct3pvJ8HM6GYlvPPsIFIXTs9tz0loc
	U0XOMK7q4hhUhVNfowMO2W+KuiYetgqsiNWn8XTNDN8WzQ/tGmkXRx1XtqOMspzn6VI113qqV01
	8szqmzPAlnhDJgASUILn9FEVHzBTBVmnFfIq90Oj4iECnOFLrvbeIfE8BXx1y+kZdbOf+xxMpzf
	xmZVxsbDMw3aAMdENfDSkyJr418BQSoLKCNN4wZs/4g/CwtzU00xrER8fKP2SPNRNT2RgEqALrb
	r6o0qAKtj5sL6nuhg8nvv/N7s+igIFOUkkOmRMzKg5a7IX3GGUeX32BGYkfTSJQGEuMs9Ss+S0c
	QWVYn1ghu5LL3R/Qwo2VjmipKExWeFeAuHIWrhW0irMfKDcAfCjFIIWBU5Dp1eHmu4byJ7dCB1I
	TpCA+uC2DIkp4lBNnvOi6DMj3lCZAKuv6zH4gopEYaWudHDy06He+WliQ4/h6zFSSe18B7CaX4U
	+pD08hzliz7gaaTkaYPUbjGxWtell7VzFPB870oFs1R+VTiSZFBiqJXzo6s6RDO1g+B0oz2da6t
	RNNt8djkUURYlANlj5gckusv8UU5Z1lBBsNyRFRt8haCjZnjyFJWtsTWAjv3JE1LDwB7
X-Received: by 2002:a05:600c:628c:b0:4bd:88e5:58aa with SMTP id 5b1f17b1804b1-4bd9e0badd5mr28241565e9.15.1797504793610;
        Thu, 17 Dec 2026 02:53:13 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm14343606f8f.44.2026.12.17.02.53.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:53:13 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Subject: [PATCH 0/2] ASoC: meson: audin: extend register range to 1KB
Date: Thu, 17 Dec 2026 11:53:04 +0100
Message-Id: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIABC/I2sC/yXMwQrCMBCE4Vcpe3YhWbQSX0U8xHSs6yHKri1C6
 bsb6/GDmX8hhymcTt1Chlldn7Uh7joq91xHsA7NJEH6KPHIeRq0stZiyA42jGzbTg5xLyGn1Id
 E7f4y3PSzpc+Xv326PlDevx6t6xchfQUGfAAAAA==
X-Change-ID: 20261217-audin-increase-reg-range-251420a99609
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1052; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=8jLdGN0gzRJyQE4xJ1bBlloN5oF9i9lNWcwSQuMPNzo=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNnK+0UtWYwuN56NcnbVuK5+I0Zx48LtGXnpOR8UD7iw/
 9rL4fS6o5SFQYyLQVZMkYVl+r3fBaVqD40TThbAzGFlAhnCwMUpABPZZsPwP/XpvL1RB5bpWjdz
 BofUTEpxX5Z7W/++yc2nC2omNrFvfsTIcO94AFP36fMzXI+GFUs92dsg8bJ73ZTcbqOd3RG+G6R
 6mQA=
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_025315_791175_0762A809 
X-CRM114-Status: UNSURE (   8.39  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Following an offline discussion with Amlogic engineers, it turned out that
AUDIN actually takes the full 1KB range, not 0x148 as it was originally
proposed when AUDIN driver was introduced [1].

This work has been tested on 'broonie/for-7.5' because [1] has already
been merged there.

A big thanks to Martin for the help in gathering this information from
the Amlogic team.

[1] https://lore.kernel.org/all/20261018-audin-v5-0-4b8cc13a1b22@baylibre.com/

Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
Valerio Setti (2):
      ASoC: dt-bindings: amlogic,gxbb-audin: extend register range to 1KB
      ASoC: meson: audin: extend regmap range to 1KB

 Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml | 2 +-
 sound/soc/meson/audin.c                                         | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
---
base-commit: d4ca287397a87eed6b15ee2b744f647b927fffae
change-id: 20261217-audin-increase-reg-range-251420a99609

Best regards,
--  
Valerio Setti <vsetti@baylibre.com>


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
