Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EBA6606A31D
	for <linux-amlogic@archiver.kernel.org>; Wed, 16 Dec 2026 14:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cP4+a58h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SG0PPCag
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XOZQhC26Ld6E07WPAgdw/WhwxMwH82hUWw8WJtLO6XI=; b=cP4+a58hn4eYjePQ5sT8SZDpq4
	S6lu+oO/Un5k6e3Lhuh9Eix0V7fMuHy/I0ebkCnB0bYD9Ka5ZkvvFaCXka38JcYbSE+yNagYDh8un
	TmKQYpnxj1MZTfW27cXhCJXDEkWCurgR1r2Ii3LPYeihu3civCXq+ZigulP2o+z73oBKmfP1x3k+P
	OwgWvZ2rMZ3rSnau+Z+tvoGvI40zniGUw4ivES+hqSUdO8XQq47xUqheMNZ5hcO3MOTF91hkcyL48
	pIwYajBxQhxiah/vexlL+FQmPrttoZMrKL58VKgbOs6zonZtw0/JzniyrCdscdBPN4q45YFqEdoqe
	j1pJ8sJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpjr-0000000E0Z5-12CP;
	Wed, 16 Dec 2026 14:12:15 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpjm-0000000E0Y8-1TTH
	for linux-amlogic@lists.infradead.org;
	Wed, 16 Dec 2026 14:12:12 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-49412eb1474so1252916f8f.3
        for <linux-amlogic@lists.infradead.org>; Wed, 16 Dec 2026 06:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797430328; x=1798035128; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rl8yCYypPdSSet1p8gxXHw+zUpIjm13sTe3wyxAR0ew=;
        b=SG0PPCagfrvKW3EE8/rkbsQDDLIQaA+4KyxSsBUAjVoBZZjfqcVtlSdWN1MgI4XO6H
         PhCdwHhQ0t2FQCMoj+bq83DGbKuvwHugk3R0X0I/GPLWiNrO4MbLh9HE+/NvbeaVFfxt
         XSkCbgMe8Yfc96QG9+oCDt6B7SyMc/DXGEQnh/zG+btG5067g0pWg2/hohzz/Y8+bPJu
         FtPMKI715TYcO+TfjJRkTS3JIQDf4m1m89/MfdGVwuutIccLvOSG7wO0v95O3JSHPEkn
         NvDa1ccwUxxCGOyzwxPdncKuOs7pOnKK1HJasdDagP9102Ab4IKLv/8YjFKlETwVfi0H
         NMNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430328; x=1798035128;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rl8yCYypPdSSet1p8gxXHw+zUpIjm13sTe3wyxAR0ew=;
        b=sqyGqWIHzwDlzczaH55ye2T39yA2entOi1L13B92dcpAytwzr4YDASUiAAxYBNoysS
         STcHJTTT15YT4MEKgJfsIw8kOjbv2oXzQ1C5U0kp4lDhTRCf1QYq/IfzUZB1xH2R13vZ
         K4VoxpfT+ivpGTR9ZyAzfN8dhBiQuGI++KME30L2LL6AasHhNz1IcnzdLgslFHYBvQOL
         gjv4UbAW7UQW+osDbzECVI4Md85mKtpZJYpcwzF+7JULIy6W9WRAInCYfoM0JJNrg69b
         dG0E12k3ZNSkr1ICXWrNwPkmS9c9r8nu3hfdYiecgtMZO8iWUco1ciIM1X8/5DS208C5
         xbFg==
X-Forwarded-Encrypted: i=1; AL+hErF0NxmHqaQS9PvulCaKQUQRtPLDj91UI2XMYhraA7LYCuby9qSWIa3Azfuan0ywjcSzheLbfYBnw/X65iXu@lists.infradead.org
X-Gm-Message-State: AB4q+uHBL6A2mqcYl6bMlFqritD9r4rjl1CiTmELnIp8DQ64OoPIpXBQ
	mowA/hNOk5rFZeHKAYzASK1PbLVR4AqOtbRW9/tCw4WFXFSqYcFTJxeyN2iexqGC6OI=
X-Gm-Gg: AZFdTZfquX93qIiwhtp9TNqiGoq+coLdFsmFxMVKn07hq5FLr0j5UdixAVAZ4dcmsWi
	4UQfGAVpq7Wax2bkshIQkNOpHazf0gxbALR/TIRndJJhAgYEYj4lizcql/tRSN6cLL9jkFXCf2M
	MxI/IDft1oLnMafa1Hwnd0OClVYFJWB5XbKs/ouBFPP1y+MR8MS5giHr/2PQhAiyrPSzYKR1pfQ
	TmDwlWaFaoCVq7+hjMZQ7t+oszSP9SOnAhslP6GkT3AdGn3QQ7JnzCHIMwHLHPU0WfVzSby+dvy
	gt6aaBmPr+0oA8PLDKrmRItuU89ZUG8dMVFnlsuUSGpN36dH0arQUbcsSxA4Tobk4zdH005OIYF
	Gdk1eHjoR2wsBfvqm4cYw7zimE16vQnUJgMnpInb+e/XZ6KASlHISYiasChWgzHi+AVocYKoxSJ
	tCacCzM1U8JMIkRXurPntJEvngBuj1kWQTw5PhcwIPfzha38Zys3qkMZilehW3VXsxxDqc6iB2l
	P7NrS37lOmC4fS61MdCr2/KWAPabPrxv9o9B5CQ5AOlj9wIobztIKtUpodt1E9oTto9dFPlutI1
	yegp7C9c8hUqJ//DYJwsK8xXVapVFiBf5Rb3x+8GKwmchFZAB2w5ST4jVgS6MZk+dq1mtdK+PA=
	=
X-Received: by 2002:a05:6000:220a:b0:4eb:65e7:b4b6 with SMTP id ffacd0b85a97d-4eb65e7b678mr1048156f8f.44.1797430328585;
        Wed, 16 Dec 2026 06:12:08 -0800 (PST)
Received: from [192.168.3.100] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm6143076f8f.8.2026.12.16.06.12.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:12:08 -0800 (PST)
Message-ID: <57d9c35a-bad8-4943-9aba-54d9a2eed65b@baylibre.com>
Date: Wed, 16 Dec 2026 15:12:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 0/7] ASoC: meson: gx: add base support for I2S audio
 input
Content-Language: en-US
To: Mark Brown <broonie@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Liam Girdwood
 <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
 <c18f254a-cdcb-4a1f-867c-0130a2003e70@sirena.org.uk>
From: Valerio Setti <vsetti@baylibre.com>
In-Reply-To: <c18f254a-cdcb-4a1f-867c-0130a2003e70@sirena.org.uk>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_061210_965642_E0A9A5DC 
X-CRM114-Status: UNSURE (   9.76  )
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
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 1:03 PM, Mark Brown wrote:
> On Wed, Dec 16, 2026 at 12:16:18PM +0100, Valerio Setti wrote:
>> This series is the 2nd part of the initial RFC [1] proposed to add audio
>> input support to the Meson GX SoCs. After the AIU reshaping series [2] that
>> has recently been merged, this one adds the audio input path itself.
> 
> This doesn't apply against current code, please check and resend.

Oh, I'm really sorry, I didn't noticed that you already applied the 
series to 'for-7.5' branch.
I will update the series and just send the difference.
Thanks for the notification.

-- 
Valerio


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
