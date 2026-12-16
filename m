Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A8A4606A338
	for <linux-amlogic@archiver.kernel.org>; Wed, 16 Dec 2026 11:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GW+LKzqy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cfeKYPiY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TCBXl7QC2wXtIAFYf2lsOLhWCnqhvANQa/IWoi1o5uw=; b=GW+LKzqycpl2/KOa5XfDLsTq03
	vkaadWE+cjuNzT3Gwfv8zBnyA/qwjcVxExKIIaAjP9U3XqNHZ0ORf+6AfIXBbvJtIzDVz47y7qks9
	iDNBfo1CybW65Ck3m1kENCefOcNwS1ySRt1mxJPRtypIte0zdEj/vyKqN6dxMKD2FuWkBcBscmtXP
	LWmDFYmqEyUtXe2MMQLekAwabv/3fTpMvzy3oAWb2nyRQFHJLhpFx4pg8MjQu3eqXuA+krec3xzYK
	PFAcp6yGWMLjcYX11OEMW0Kv38Tt2r8YMs4nU/7E4+nsEnxWu8dgZDzhvV1o54yru2xbxOqoaYHKG
	votM5Hew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdn00-0000000DWmW-2bVS;
	Wed, 16 Dec 2026 11:16:44 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmzr-0000000DWap-2hWt
	for linux-amlogic@lists.infradead.org;
	Wed, 16 Dec 2026 11:16:37 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1128458f8f.2
        for <linux-amlogic@lists.infradead.org>; Wed, 16 Dec 2026 03:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797419794; x=1798024594; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eOcbsyHNfsjK/ZIoPN96hQ0ffU4qJzlWXLwf+YHCU3g=;
        b=cfeKYPiYIBUrGi74zXivcCoSs7BjWy1LK5DqIax0xgW69S6xm9NuUBCN5he9NvWu4l
         Z1YAZvIUJ8pGBHfigtRygaTqOyzqznh2O9Z5hn+LaSDR7QKTJuxr389T+I71YbOVWLnB
         0VDKhT0MizUII9Z1RXuOmxEILJv9VxqQT4MWvdHU7d093zPiEYYJRB/8HrXmJfqz5zuE
         aQjhv656U7dXxrHj8nTezChXD9YF5s+hbh1d2SMoHH9hEfxQ3b3ThHoWIQP5uhPLJG/Z
         T8L6urqhkSMEfTEQyqvYh+kbwrz2AlJRudFqtSWouoVlMOTE/bu0FdTBzG9e3jqAarSG
         j4Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419794; x=1798024594;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eOcbsyHNfsjK/ZIoPN96hQ0ffU4qJzlWXLwf+YHCU3g=;
        b=BXoiWbSc7dkUsZdF5Ds0Bz01STOHK5DRgELlExjcOXL6YLxJwnzWduQzOWHSOUUGY1
         1B73DMGRkUFEF6orAo7fT7eqSC7Si7VF69ne6OSWherR0leYRr6lodm8uejD7P+JzzhI
         ZOER9IJ9hwfrHwNWTPEkc8Vqim4HoXIbhKh973FipLVkXk4urJC0k0Q0zNrr1YCTr7Ne
         RvL0yFlyWhsqmk+9zVC11dFmjf3AAf0Eh7h7ygbVDG0mZjpMOsclTkktpuoLBfOfW68B
         d7CGwvbho+r899Zplnd1UkrOTj2Rq/EF9TxnYJo+xdfY5RqvMhO/n87GXG3dM+2m3LHZ
         gAKg==
X-Forwarded-Encrypted: i=1; AL+hErFxWwTZzc8FbUKj4pJqCbmYmqs1SwV8uR/n4mopu4X9YiSYgJ7OWdcGk6IC7VVu+tB9OhSwys2ZvriOwBW5@lists.infradead.org
X-Gm-Message-State: AB4q+uH+OwxnMyQO6kphzhgw3sWGVtAW4DbWAj+ulg6Y9rjmf5HQix1A
	c/gPGPeSvZcRm8mev7C665d6CaiH3ej1hLUhbWlcCwd5ynNopBmdjIiM1h5g2tX3Gco=
X-Gm-Gg: AZFdTZddu1FEfeJLMfmKZTS9z8TjeB8fS6kUnTMaqvxgw7z1qX4tSajhp+LMs715RzT
	kdvujRLoMvUFr65KI5tTrQfEwTm19qRbuyG1QQuG66PR4lZ6XYFjsZSxWAvZmKG+C9FF2p2OmA8
	6NWhaJymwQ/tTtnv91O7ma6ew85VbqWvxI425dMulvKOKwcOD0Q3I/9JbCe+WPVM5YFI9WO5sj1
	3AIecTkrqB9peBX+7U/DWFCdUKjYRsLkFO37nIuDwD8YBR2c5sevko990z8gJRqk+2cRBs6vUfz
	DG7vZZLddFymNa7C3D5eOJkbvSvOQjU+mmS33QJHAtUka745RDuakbDf2c9bLMNZ30wFWNzD653
	4NLK/SZpeJizKwBOaIaebFSguEcTkqswU4c7OnC4BhvpSK6PEV0dmriMlXSh/msVjLMcvxcU99s
	PFDuJjzH1eucBFijAm6dGWEr+cyJlPsEv1R9mfNK64j3PGvMgEoXlEpTiguacr6nzeX9uDGTUCq
	0G85PeoXxBvkZxGNIUGn9LXnq9YfMDaiK24+DtNJOLEhI9LfbfjIOdBELjXtT324LCU+TwSUQR5
	Vtn0SiOQAfFiOvKpaSenjP22S2GFgpaM+Ah+L69B/H5JKjA=
X-Received: by 2002:a05:6000:27c5:20b0:4e5:5137:a642 with SMTP id ffacd0b85a97d-4ea5bb7e173mr3489648f8f.12.1797419793668;
        Wed, 16 Dec 2026 03:16:33 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm5015937f8f.30.2026.12.16.03.16.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:16:33 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Wed, 16 Dec 2026 12:16:21 +0100
Subject: [PATCH v6 3/7] ASoC: meson: aiu-encoder-i2s: ensure clk divider
 gets disabled in hw_free
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-audin-v6-3-8589dad916ff@baylibre.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
In-Reply-To: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2507; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=kQsKTrzimpNVbFJe8eoL6eDhQnzqUkUfZdxwJpDxaho=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlKxdwPdih6zUz8eE47Zc8X0QLVEs7OA18cfocve+72w
 NE7baJbRykLgxgXg6yYIgvL9Hu/C0rVHhonnCyAmcPKBDKEgYtTACYy243hv1vnxX2cooYO8/un
 TRESn7ZsdWnl4fB3V1+YS8vm8W7nW8jI0Cb++ZOmp03Z/fu3f99+XPyk/M+UoJhXf6Rn71j04vv
 8TTwA
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_031635_705817_F849B0AE 
X-CRM114-Status: GOOD (  18.53  )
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A recent Sashiko review [1] on this code revealed the following problem:

  If a user opens both streams so snd_soc_dai_active(dai) evaluates to 2,
  and explicitly calls SNDRV_PCM_IOCTL_HW_FREE before closing them,
  snd_soc_dai_active(dai) remains 2. This skips disabling the clock
  divider.
  When the streams are subsequently closed, the ALSA core skips invoking
  hw_free again because the state was already changed to
  SNDRV_PCM_STATE_OPEN. This would leave the clock divider permanently
  enabled, potentially draining battery or blocking system suspend.

This commit resolves this problem by using the 'clk_enabled' field of
'struct gx_stream'. In particular when 'hw_free()' is called on a stream
the code check what is the status of the other stream and then only if
both are off the clock divider is disabled.

[1]: https://lore.kernel.org/all/20260917212019.4ECE61F00893@smtp.kernel.org/

Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
This patch is unchanged since v4 because, as I mentioned in my reply [2],
based on my understanding the race condition should not happen. In case
I missed some corner case please let me know and I'll be glad to fix it.

[2]: https://lore.kernel.org/all/d90324be-c43d-4d28-9f1a-e28e437031e8@baylibre.com/
---
 sound/soc/meson/aiu-encoder-i2s.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/sound/soc/meson/aiu-encoder-i2s.c b/sound/soc/meson/aiu-encoder-i2s.c
index 58dce9f08c9d..70ea39c77b32 100644
--- a/sound/soc/meson/aiu-encoder-i2s.c
+++ b/sound/soc/meson/aiu-encoder-i2s.c
@@ -219,16 +219,14 @@ static int aiu_encoder_i2s_hw_free(struct snd_pcm_substream *substream,
 				   struct snd_soc_dai *dai)
 {
 	struct gx_stream *ts = snd_soc_dai_get_dma_data(dai, substream);
+	struct gx_stream *other = snd_soc_dai_dma_data_get(dai, !substream->stream);
 	struct snd_soc_component *component = dai->component;
 
-	/*
-	 * If this is the last substream being closed then disable the i2s
-	 * clock divider.
-	 */
-	if (snd_soc_dai_active(dai) <= 1)
-		aiu_encoder_i2s_divider_enable(component, 0);
-
 	if (ts->clk_enabled) {
+		/* Disable the clk divider only if also the other stream is not using it */
+		if (!other || !other->clk_enabled)
+			aiu_encoder_i2s_divider_enable(component, false);
+
 		clk_disable_unprepare(ts->iface->mclk);
 		ts->clk_enabled = false;
 	}

-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
