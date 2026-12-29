Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CD2606A335
	for <linux-amlogic@archiver.kernel.org>; Tue, 29 Dec 2026 11:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DbdmSXKE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=i6aZN0yo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0WAIZKnH8MxRMa6cthYGuWLXmwT6Dldw3cJ9EA72MXA=; b=DbdmSXKEFaDRmGiKXcnBCuzR2q
	uuRGjpHkRVznlcwyz8zvHGPVhLlSDbwP+Y+QzYw9RJed+Pp3ggnUR7fEoQcLvPugo35bkMQUuGLNS
	I8HZpJXUinTqakR4ZJ33w4LJnTlqc0oVlgLkQzjUTTJs0UIX+T7bN/dvqEmbW97yK7l4UPDhF5ZF0
	Km4zrmkwIudFHzrmtQ5jVpQKPujFf8U0grbIX0Bn08y2xMCiW5EvljbeWcw7CHm2vjtX3F9kIv5eK
	UMeNWxaWG1id2gEopd4zWxzWdaVjV+YTsyo9/BlkAS+jiCmx8zmpYwGQDwUEtv55BGRdEcY1uGfBJ
	pG97ecwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVfW-00000003tTg-2jk0;
	Tue, 29 Dec 2026 11:47:06 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVfT-00000003tPb-29XT
	for linux-amlogic@lists.infradead.org;
	Tue, 29 Dec 2026 11:47:04 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso54428685e9.3
        for <linux-amlogic@lists.infradead.org>; Tue, 29 Dec 2026 03:47:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798544821; x=1799149621; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZbQn5LUzJLsc3x3q9ENhGHvfbLyK5NLoftTFPwrQrmE=;
        b=i6aZN0yoeEXPveXc1G4gLIWmL15kkt61ek6trmK4l9n4Km1WOxWgHt3qDNRBzuS6sc
         vkq53zTmPRLZUNoZK4TLQazgWrfhArhEM9zieWFwaedAgRZbbXupnCx43KjPqYGh19B6
         RdEdrCaXVPMkP8GFBjNI7ZRFwe6t8hh6Z4BswxsWI4fgulpwAArkXT3/0nljXHiAA7oA
         EbX9ioE354FE1Yo/tKGdd5EIrdE26zf3RjLtcnG/0LJnr1LnZE+rpubnSgarREkQqh6a
         2Z3ENscyYXtG4h/LagH5gagn2oZSIRpoR3hg3xEn5pM202TNq0xJ0ECOJIh5OdpC7EXX
         Kg4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544821; x=1799149621;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZbQn5LUzJLsc3x3q9ENhGHvfbLyK5NLoftTFPwrQrmE=;
        b=TSZ6TvcnO3Qq51ryo5qzbKvMYkoGIqBqia4AWUieIuH9rjdXG/OtG1T0WuQryaFS3C
         WtyOw9C/deV60KG9c8uJX7UfjlXeubgGY/JS4t6xVXjhwYpI+bsQJfkSfnPzJ/gzqw1L
         6kgCptJz9pUc4F4ebG6qPXyuBFvGpxDOoCgpupNzGZD9nqs+dD+pm7D8Zay81BAv5OYV
         FAnB6p7VIM44RNVMyMXI0LXaphYMWgqZRNGXWXHXAJkLA4XQdTemE0nDJBRyhASBHieC
         diphEqB6WpC4hCVdqoZ95nneTsauORrFk0uKcBqCBJe6yfi8x3aKQ0czmuPBUQOkCa9Y
         xQXw==
X-Forwarded-Encrypted: i=1; AL+hErFjQeY/IRSbpBQTMLkWvozxFz/J/JqxqW4o6ymVF+gQZdB3Zzs82uqD+ResFpFJWgWNycKh+dW0Z8Rn8dMR@lists.infradead.org
X-Gm-Message-State: AB4q+uHMpbdnpM6MoDRKc7N7fcr4UDalufWOhU827enllYJ8lVZ4dAzc
	fICh+CT0vxKV8SCRW1mMxGfzvjuQWLzjqw0LIUnxnOks7sKD53+CEuzOAv2zik/42wpy93JJs/V
	4X2HAR0Q=
X-Gm-Gg: AZFdTZfOC9HjqsrylHdRmAFyaI8Dq8P3nt/h4vRZz9tbe88vwB936zZ6Rd0/+CEVcaY
	D9vtOmak3m0Oz5YLV10PTPwv/4jyTZZLwJygw1pEdna8LI+st3aN1KmYOZ/WmaKv+zGvyMMRxXD
	brlVXSpCUVqnbs/i818LqSlu8X5VemQZy5im4TxO0SyQ/mc9hoKHiPunAvq4+m7bXSXFWnaKTah
	uNR8K11NZ4eIMUBZiurQqqE/92rqO6k52o9xDpMqiThjDC06ZNSWR/VFv84tkSQdT7yE6vIVkG5
	8gj3OK4UnivTT5/3I39CHKBeahU7zzkUNwIfoWtQ93ZYWv9AQ2upB5tO9J6hTuMMECKkVXQs6Lr
	70Br5vmAnbeu0NrV85OSFV3XKA9VxW31OCS51ydbL8iLj0ENmofBrfbpV9rPHk90YOyf4oiAesa
	8XLCZ1JeeFy/zOiJe1l3zCCgupXkcmcQsDH/2G+ujV6XX1ZwC2B69Yr+5uQu7SnM2O3xkctaTi3
	v34to0SD+RBDS/9P/DKxSU5hpted5vS05nH9z34cpYDqtPhRld6GZWqvaBRGWmhb+cj1ae4MDK+
	+pLlgMD1FJ6yEUC7eiGkbi9Yk2utehMuZXVj0tUXA7EvZ+cgo16iPCMOR2YlrPJCYhyrQHMQJ8V
	6jtRbX1mf/gTiJWwkx4b1dOL7w5gRImUGi16lDvYuP3sA02sdWQuUspT2Pw==
X-Received: by 2002:a05:600c:3e85:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bdcf8d67e4mr359829765e9.21.1798544821636;
        Tue, 29 Dec 2026 03:47:01 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm52680858f8f.54.2026.12.29.03.47.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:47:01 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Tue, 29 Dec 2026 12:46:50 +0100
Subject: [PATCH 2/4] ASoC: meson: axg-toddr: Add S7 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261229-upstream-s7-audio-asoc-v1-2-b92dba53f52e@baylibre.com>
References: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
In-Reply-To: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Jiebing Chen <jiebing.chen@amlogic.com>, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_034703_576759_200DD3B5 
X-CRM114-Status: GOOD (  11.63  )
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

On S7, the capture FIFO (TODDR) selects its input with CTRL1[30:26],
not CTRL1[31:28] as on SM1. With the SM1 data, only input 0 (TDMIN A)
is selected correctly: SPDIF in, for instance, captures nothing.

Add S7 data with the input mux on the whole new field. The inputs above
15 are reserved, so the SM1 input list is kept; the rest of the FIFO
works as on SM1.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 sound/soc/meson/axg-toddr.c | 56 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/sound/soc/meson/axg-toddr.c b/sound/soc/meson/axg-toddr.c
index 03512da4092b..0093ab03c41e 100644
--- a/sound/soc/meson/axg-toddr.c
+++ b/sound/soc/meson/axg-toddr.c
@@ -25,6 +25,7 @@
 #define CTRL0_TODDR_LSB_POS		GENMASK(7, 3)
 #define CTRL1_TODDR_FORCE_FINISH	BIT(25)
 #define CTRL1_SEL_SHIFT			28
+#define CTRL1_S7_SEL_SHIFT		26
 
 #define TODDR_MSB_POS	31
 
@@ -325,6 +326,58 @@ static const struct axg_fifo_match_data sm1_toddr_match_data = {
 	.dai_drv		= &g12a_toddr_dai_drv
 };
 
+static const unsigned int s7_toddr_sel_values[] = {
+	0, 1, 2,  3,  4,  5,  6,  7,
+	8, 9, 10, 11, 12, 13, 14, 15
+};
+
+static SOC_VALUE_ENUM_SINGLE_DECL(s7_toddr_sel_enum, FIFO_CTRL1,
+				  CTRL1_S7_SEL_SHIFT, 0x1f,
+				  sm1_toddr_sel_texts, s7_toddr_sel_values);
+
+static const struct snd_kcontrol_new s7_toddr_in_mux =
+	SOC_DAPM_ENUM("Input Source", s7_toddr_sel_enum);
+
+static const struct snd_soc_dapm_widget s7_toddr_dapm_widgets[] = {
+	SND_SOC_DAPM_MUX("SRC SEL", SND_SOC_NOPM, 0, 0, &s7_toddr_in_mux),
+	SND_SOC_DAPM_AIF_IN("IN 0",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 1",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 2",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 3",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 4",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 5",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 6",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 7",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 8",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 9",  NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 10", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 11", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 12", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 13", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 14", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("IN 15", NULL, 0, SND_SOC_NOPM, 0, 0),
+};
+
+static const struct snd_soc_component_driver s7_toddr_component_drv = {
+	.dapm_widgets		= s7_toddr_dapm_widgets,
+	.num_dapm_widgets	= ARRAY_SIZE(s7_toddr_dapm_widgets),
+	.dapm_routes		= sm1_toddr_dapm_routes,
+	.num_dapm_routes	= ARRAY_SIZE(sm1_toddr_dapm_routes),
+	.open			= axg_fifo_pcm_open,
+	.close			= axg_fifo_pcm_close,
+	.hw_params		= g12a_fifo_pcm_hw_params,
+	.hw_free		= axg_fifo_pcm_hw_free,
+	.pointer		= axg_fifo_pcm_pointer,
+	.trigger		= axg_fifo_pcm_trigger,
+	.legacy_dai_naming	= 1,
+};
+
+static const struct axg_fifo_match_data s7_toddr_match_data = {
+	.field_threshold	= REG_FIELD(FIFO_CTRL1, 12, 23),
+	.component_drv		= &s7_toddr_component_drv,
+	.dai_drv		= &g12a_toddr_dai_drv
+};
+
 static const struct of_device_id axg_toddr_of_match[] = {
 	{
 		.compatible = "amlogic,axg-toddr",
@@ -335,6 +388,9 @@ static const struct of_device_id axg_toddr_of_match[] = {
 	}, {
 		.compatible = "amlogic,sm1-toddr",
 		.data = &sm1_toddr_match_data,
+	}, {
+		.compatible = "amlogic,s7-toddr",
+		.data = &s7_toddr_match_data,
 	}, {}
 };
 MODULE_DEVICE_TABLE(of, axg_toddr_of_match);

-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
