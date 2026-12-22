Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD51606A333
	for <linux-amlogic@archiver.kernel.org>; Tue, 22 Dec 2026 17:05:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GhTK6tYF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fwrAkt1Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JwaupN5h8veoILV+pFX5BX2Bo449ydkXoOjxWp1xi0c=; b=GhTK6tYFOoORdpMv1GDxXi46af
	8FzBELZXJAgnDq3OrS1FrjqiDNxS6lCfA9pkA7CBiFCnMadgiQxXpDAjYIAby+fohXeyQIWTIU25c
	ylYbsyEELWrAxtuObueceQq9KiKGponzuC0lzW1Xrbbujy8nD1+VP0HjtNNWmQPPfb7Uhi4MHF1Og
	wYxgjuUtc0WUEIfWqGr0Lf2MsY3h2xnyl4/kXa4u7Iy1EtKbiVesm605BeOQReTy9qICO9mKxceWI
	kMusWCismUiHHTvkmH9NnF8RR31MlhwL/W3IJ4unCLDwy+DUTsb+T3B21K1bs0KfJ8Rq3h/wyo9ft
	6OejP7cw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Ic-0000000B9mN-3WvI;
	Tue, 22 Dec 2026 17:05:18 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3IZ-0000000B9jy-0XVM
	for linux-amlogic@lists.infradead.org;
	Tue, 22 Dec 2026 17:05:17 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so756541f8f.0
        for <linux-amlogic@lists.infradead.org>; Tue, 22 Dec 2026 09:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797959113; x=1798563913; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VEFX66r51XEZ+vzt2B6iFvdOz+IO9UmsPejP3zb7xgY=;
        b=fwrAkt1ZXcX0Z7gspTrxkftMSuJEpP8qyWlOdghd52DWuksXzaSoqbSfJoyjRb2v2j
         tzaGL66kPOyUtWPQaKpMtkQfDvUwwU6JbPwbZFo6LrQUgBDiLvgxoGbV7sZTTjXySWxv
         n0q8YDjfkJR9jj+rXtTy6U3FN6/l10jM4ZduWoMuQpT2CWoRvkNeBL1a0ZVufZyahPBw
         xXP8EKs/6d4p3ZxuxqSuAndnUgOVuRGz3mc+6xEqv3Iq2MdhsIwuXLJ65Wn2HhGQFGPs
         tmD/jdTVZBesHTibDu4e/H2M2kRVmJciyAVj6HyYYSw2CULwLO3J4lSDOCS9Wdc8keZP
         My1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959113; x=1798563913;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VEFX66r51XEZ+vzt2B6iFvdOz+IO9UmsPejP3zb7xgY=;
        b=P4L0cOZVV3QpvRdrUMSSXykacnBBJpeuID8L7fx12BHcP7LJRGjImSAmsLmeQA6tc2
         09nzvb6RsYlsFnwL1zv023nyhJp2oXaGAUjoPBAzKsPsWROP608ZfKEWRvGXEHzxrgJq
         71r+PDqr+xk0ojARrU5meDgMfb4vFboBrjoMSPNGIiGYHj9h9j1UW1N0gdobEQC+tatH
         Ed7ZKbu3NGwc8X9dnjt1uZW0KpxpkOvpREKI4FsS1HquaP1GT2ZSkLesMJp9b0Jhv350
         qlzJebkFOj6lCjuyG3MGUrRlACxUyIQ05PjaKn61bo7ecggySSN5klRz+Qmzf6lR3Bwq
         ozXA==
X-Forwarded-Encrypted: i=1; AL+hErHYZhHLGWAyWBfhSq24kqeQWlGM1a8B83Ds4ZJLf4HZaRf5+QYEPxJJCOj7f1acVtWY5mLbm24uXV/DxqFO@lists.infradead.org
X-Gm-Message-State: AB4q+uHiDXjSvbEX6u/2g+zub6dtpSWiXoIeb6R58ifxsArli0XH3cdu
	9Dd7lr1qRZjY5NhXdVvXrnsi5IYx88/+CcNQItdgt0a0a9cYVkFgDmJTHUB3Yj0AVkg=
X-Gm-Gg: AZFdTZeDLcazB0ZoEPA54B/7BjGDrKoFamOTvYOkx/IZAVzRrvh5dBM7MXLEznyBhtq
	dOaTPETvWVgjQ/1a8c9qgEn7aYYS/FCeTju3V/jAIRoaGHKQhop9FoGrsQX2TyUmRFjdP+tANfH
	8t436r3VKqVVXGn5aUI9xA2P1qyfHPdpILi6q3+en5S0RhNoNTqiw3hdpq0Ew+u29Fd0DCFk59N
	Duer2qzVpJ0ZMKKfWyhT3d1Nj0Wqfy+xbf6JcfDIiKFRY0r0nBweMErk1enfyVngNwi7VCCjR/5
	Wz51RLVkIGIm07lx4wjUO1r5dYd6je3+Z5gdEiTx+SiHTOboaBHyPGvd1HF1WlSi2fi7lgHhARI
	OfHXmPJBnCk2iZN3sbmrSrRvg2xuhekqLGxnIsk1EkduudBn2LElVvPsf3TE8mk0Cvl/9eHG3YN
	zb2ObU8HUWXv0O/hrzS2fp/WN+yVLHSckmIvf+dfvqdfBIik8/E0mDBugyhOppSh3jp8KKSkRbp
	n/cGMhwZ2NjStATWL4SjgsnVuwdsj9nNRu6otS/v5gh2Zz0XYrH6bKaTH38hYfbZGN77SaACZRJ
	9W50ftbWjlWOiEGNq8zHvQrb+6U2lZNfl8qU6qdVooc1iIY=
X-Received: by 2002:a5d:64cf:0:b0:4f1:37a2:cc9 with SMTP id ffacd0b85a97d-4f137a20f24mr3717254f8f.36.1797959113250;
        Tue, 22 Dec 2026 09:05:13 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm21368686f8f.19.2026.12.22.09.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:05:12 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Subject: [PATCH v2 0/2] ASoC: meson: audin: extend register range to 1KB
Date: Tue, 22 Dec 2026 18:05:03 +0100
Message-Id: <20261222-audin-increase-reg-range-v2-0-b2a3fafd59ba@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAL+tKmsC/42NQQ6CQAxFr0K6dsxMgyCuvIdhUYYKNTqYDhAJ4
 e4CXsDlS95/f4bIKhzhksygPEqULqyAhwR8S6FhI/XKgBYzhy43NNQSjASvTJGNcmN09/DkUrR
 UFJktYJ2/le/y2dO38sdxqB7s+623Ga3EvtNp/x7d5v1xMzpjTW5dmmYuRzrTtaLpKZXy0XcvK
 Jdl+QKim1dE1QAAAA==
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1902; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=HFrdDTZyFyZgvWTBh5kX2lOAtRg7VaomOZ14NSl7IA8=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlaa4/ON/969KZelr5fXNivvXrfLGdu3xxiaBj6TER0z
 jG5kx7SHaUsDGJcDLJiiiws0+/9LihVe2iccLIAZg4rE8gQBi5OAZiIVB3D/+ycjYu0nHseL1P+
 vl195xEtnlad2yJ1J5Y0Pm3NOzlPxJ2RYXaf9d7EygONb/99dEux3t9w8NPiI7faOeYYeHeve8l
 RwgAA
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_090515_195296_241B46EB 
X-CRM114-Status: GOOD (  11.04  )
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
Changes in v2:
- Dropped the 'Fixes:' label on the dt-bindings patch. [Krzysztof]
- Link to v1: https://patch.msgid.link/20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com

To: Jerome Brunet <jbrunet@baylibre.com>
To: Liam Girdwood <lgirdwood@gmail.com>
To: Mark Brown <broonie@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Valerio Setti <vsetti@baylibre.com>
To: Jaroslav Kysela <perex@perex.cz>
To: Takashi Iwai <tiwai@suse.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Kevin Hilman <khilman@baylibre.com>
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-sound@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-amlogic@lists.infradead.org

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
