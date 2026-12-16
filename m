Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB17606A321
	for <linux-amlogic@archiver.kernel.org>; Wed, 16 Dec 2026 11:16:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tss0wsoj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CGNTy7Cx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fLGcMyTVwRiMRkyqMUHuIG8EgF00HL6wnK1zuHA9LVA=; b=Tss0wsojihzWiSLUmoBIc+g6X2
	8cIgaDMV32Z/i7MVq3mwIYTUyUlmYK4khIiBE6OXwC+Xq8Gmc3nNk/1b5vfG78Zv8KTozeZ6FlMPt
	qKn6DMPX2ak7D/1v1WNC0z625Qqt+R6C6W3C6Lej30HdSYh9sqqW5nTI/QBASsL2uTrKHnQxoNMk7
	iXPTmBBcbDP/dhKZrkQW/pGGZ7C9ixEpxlYvRunxuPehuZnq23dnWf2gAKx/007szRsa9Zs+dDeI7
	NOdcaUThoSPbyDixcv6h8Nhrvd8swgw5ofktpRcOVfg8jsmb5Ql8TsJSw0QbJ60Xl9cFi3TsQKqCX
	WPvYOs+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdn01-0000000DWpD-2EU6;
	Wed, 16 Dec 2026 11:16:45 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmzv-0000000DWe7-1xQn
	for linux-amlogic@lists.infradead.org;
	Wed, 16 Dec 2026 11:16:41 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c5235be7be9so283594666b.2
        for <linux-amlogic@lists.infradead.org>; Wed, 16 Dec 2026 03:16:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797419797; x=1798024597; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H7fZ9zZuHpF5ebq4/2Y7LxMado2rOXMprTEOu0oruwo=;
        b=CGNTy7CxKTgNdtiRpRmDqPjJS3I81WQT5ykV0JK/o0U9i1piBrVshFQ/tf33SpU5Sq
         dbuj0v4bG6KS+dQRMQjnfg6qEy3cJCKNZxpOWAVQ5KrQWQfRfdspwroqcUpzwPG7YEoX
         LWkaHGqNGDfDzMwOwMSPNXKYuap1Xj5Wyk8wdVlve/3R2qZSjOcE6g+8Nr2UiO4JGopE
         CrLvCoaMiwD1SSNlMJqpau3MWQZpqknUovX3cUc6P7/LLxH89n+Fxdt7dag3j3acAMrc
         pAcy9K4MHm1G4jY7qJ6ZNbKDboXSj6SIkTa4wD803cTQLK9X2v7EkqZ5snjLr7TsKVS6
         jYxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419797; x=1798024597;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H7fZ9zZuHpF5ebq4/2Y7LxMado2rOXMprTEOu0oruwo=;
        b=MWmJ6zLwSKbvWmkjEbCQr93XSbqo4kZ7rimKMeQQisIhY7iTXpDTBrsGy/bzwKPVU6
         +2MsOydq4AGBaQ9qPASQGYkcQDeRc9ou1I41HQ1wfEq7iNTRHlQNxZ0v+X3ghTYNOB2z
         tFBLQTxVEtcXhyhoCtkdIz8qJ52Mp+x/clgaTO0j5sm9LEBUrJ+292U7kjULkLOVMO9G
         L/x/XzjlvkFsbs6aedeZyMO/R4VBZcLtDNCatIgqw6QHkJi59sxd7NGxsCE94WvgewQ9
         hWZytXrBT+/nOWz1QYWqJa0Ih/JETvjFk32JJ7uolmVYS6plcF68XFXrpe+WnV49tNDM
         cBaA==
X-Forwarded-Encrypted: i=1; AL+hErHtWcug2pWr/jW+JwxEUWyEaanO7cj9PP0019j0GuQwMbUXHOQwVRomeA3ZTjk7KEkIqGmmOftjmFqLXWtw@lists.infradead.org
X-Gm-Message-State: AB4q+uFHiYVx6S+UpSBX1viDwvvFjYRq4pZBbRJjOICc2N9qIeuPg0EO
	vO8n7WimZ9HTuc/fMwMHfV3D4RarZt9fECfGWvEawoLOQjvDVkX2i7tVHVPDvpwu5PQ=
X-Gm-Gg: AZFdTZftHMYK7uZSEqny48YNQz1KdG/tOmtSHMiKhd1+9yPVmK6Yc84oj7P3enGlFvI
	ZW11XIfrRBYO06oYGcEl8lJUpLc1CWUvKRcEBkrF0YinskmvDA4DndiA+hs6ci34raS+OpvmV4L
	Ma9wCcWgX0XtPngDlNfaBRvVWnLE+byXzebLwaQDQ7CQ9ssRgVbXqcY2vykA2pISB1ne84GWx2b
	pYUQRRObY0XD/xuTPNUlx5sWqSWyiB+UIawtOqBNFVCUZLVHpSrf3cOwRO5QfbO3D5SaeGVpkgv
	Wbl4L0qoyJQI+/q3EbQV90xvx1bkg9xsciKixznb0ZAwHAGGvQp0ROPoCH88W7Q2A2mO06u0AVI
	FP4zVJtv6qjHWkqctAEcwqLAiImB/mUJRMfo0CL23BwWOG3VwO4bsVMqIRSi1GcbLjbkMfmMOtI
	V4U2csQlMEpZrvyCIADZkyyP24bZZrBJc9cyvP72ZEOK0BV/1ylUlW88wlZ9nRQmL9Zd0EXRhnC
	9utlSsUs1+r/772F0hIYquSA+cYEf4Y1nOZWNLUOoWvHD9zMgcbQbA7m0YHC9k/oFwfPz2VQG1r
	9MPSP0A4gIeHmbMGI3eYJrC1Cs60AdIOr38uU17wserEjiY=
X-Received: by 2002:a17:907:3ea9:b0:c55:7046:e095 with SMTP id a640c23a62f3a-c566e429193mr213069866b.2.1797419797264;
        Wed, 16 Dec 2026 03:16:37 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm5015937f8f.30.2026.12.16.03.16.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:16:37 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Wed, 16 Dec 2026 12:16:24 +0100
Subject: [PATCH v6 6/7] ASoC: meson: gx-card: add support for audin FIFO
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-audin-v6-6-8589dad916ff@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2209; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=llzBv11NHDcW4PlscjTwbkI6FuBtTd6N4cTFUZnvLc8=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlKxTwHo194nrxUu7HszubSztMsR39+3pe9JEjdS0Tvo
 MmHZSbOHaUsDGJcDLJiiiws0+/9LihVe2iccLIAZg4rE8gQBi5OAZjIS0uGvzKfP/xasO2kg9ys
 BKOzEy7zRl84w/JqffqSIz6erVpauucZ/nBcPfbnbq5Qmv6C5pCpfxvZ3dYoWLDbnV4osNZCdmp
 EDDsA
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_031639_634549_CA9974E4 
X-CRM114-Status: GOOD (  11.48  )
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

Slightly modify "gx_card_cpu_identify()" by making the compatible matching
string an input parameter. This allows to easily support also AUDIN's FIFO
with minimal changes.

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 sound/soc/meson/gx-card.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/sound/soc/meson/gx-card.c b/sound/soc/meson/gx-card.c
index 026f8e9fb680..c99cc7adb92b 100644
--- a/sound/soc/meson/gx-card.c
+++ b/sound/soc/meson/gx-card.c
@@ -66,10 +66,10 @@ static int gx_card_parse_i2s(struct snd_soc_card *card,
 }
 
 static int gx_card_cpu_identify(struct snd_soc_dai_link_component *c,
-				char *match)
+				const char *compatible_match, const char *dai_match)
 {
-	if (of_device_is_compatible(c->of_node, DT_PREFIX "aiu")) {
-		if (strstr(c->dai_name, match))
+	if (of_device_is_compatible(c->of_node, compatible_match)) {
+		if (strstr(c->dai_name, dai_match))
 			return 1;
 	}
 
@@ -96,21 +96,23 @@ static int gx_card_add_link(struct snd_soc_card *card, struct device_node *np,
 	if (ret)
 		return ret;
 
-	if (gx_card_cpu_identify(dai_link->cpus, "FIFO"))
-		return  meson_card_set_fe_link(card, dai_link, np, true);
+	if (gx_card_cpu_identify(dai_link->cpus, DT_PREFIX "aiu", "FIFO"))
+		return meson_card_set_fe_link(card, dai_link, np, true);
+	if (gx_card_cpu_identify(dai_link->cpus, DT_PREFIX "gxbb-audin", "FIFO"))
+		return meson_card_set_fe_link(card, dai_link, np, false);
 
 	ret = meson_card_set_be_link(card, dai_link, np);
 	if (ret)
 		return ret;
 
 	/* Or apply codec to codec params if necessary */
-	if (gx_card_cpu_identify(dai_link->cpus, "CODEC CTRL")) {
+	if (gx_card_cpu_identify(dai_link->cpus, DT_PREFIX "aiu", "CODEC CTRL")) {
 		dai_link->c2c_params = &codec_params;
 		dai_link->num_c2c_params = 1;
 	} else {
 		dai_link->no_pcm = 1;
 		/* Check if the cpu is the i2s encoder and parse i2s data */
-		if (gx_card_cpu_identify(dai_link->cpus, "I2S Encoder"))
+		if (gx_card_cpu_identify(dai_link->cpus, DT_PREFIX "aiu", "I2S Encoder"))
 			ret = gx_card_parse_i2s(card, np, index);
 	}
 

-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
