Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93EBC606A31A
	for <linux-amlogic@archiver.kernel.org>; Tue,  1 Dec 2026 12:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qKUNuc6v;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dw5UxxNu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NqN+uw/xdMiPNaX/vEUPlUH4Os4OE+1X+mksVsigeNw=; b=qKUNuc6vrkg6rPFtFQ4/rGjHb7
	zNQXY11BdrWZLS1QR0GT8oChRuldjH7UZELLo58VrcbSl3BxIlXPy1B1SLYaFMsPgELls40L4CaE0
	EOYXeWUe2peiWxe19G1UOqTFcGOB03XKLPj4I2c/OxqTQzXyVhoggdC6m+2/PsfaIcmucFGgDAapy
	DPpFoOZ0Yguw/Bv0RBADJkHyq6fp16M2GSNmexe429j6CCgXSwz1KNiN27HX6lEtm3bTIbz18FjTM
	gu8Ogknml/qpdXMsL8L/a6x2YuVzvh2kQbAEUs8jrxh7v7YPDljhFTyTdYt0375J1fqr/In80wnEX
	i3yRjIIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYN1s-00000007mik-0tjS;
	Tue, 01 Dec 2026 12:32:16 +0000
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYN1c-00000007mYs-0ezL
	for linux-amlogic@lists.infradead.org;
	Tue, 01 Dec 2026 12:32:12 +0000
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f045b921caso66759225ad.3
        for <linux-amlogic@lists.infradead.org>; Tue, 01 Dec 2026 04:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128319; x=1796733119; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jxputENLIQE5K2P0nOitJG+KOSXqXckYb+Decxw3+m0=;
        b=Dw5UxxNuRFoi6CDb588UQQag3GKBPwqXFHe32HlEYMMvyRCxRieyN6bN7ZWbp9TOlr
         LFYu5NUjX/q6rFwRru3oadn+ffGIEoQcFYldyWFxrnons0g7I9OM2JHFu2RdN52Pni+W
         lPNY5lOb9q0m+jKLMs/1fSC9lNL6+jv4g2gVB0OsxY4o0SMhfytUakmii3lJwYH0h8mv
         mqdXY1V5oWPFDcdcf489kYGb3UlQpgRcV7EWKmG402ga35LVS3Kn3WYhpNkw/JCdNOUP
         pagQqm4ZOslTSKG8OKG5Oi8HNw272YboBk0Ip+c1yb7rbCIuAnpuQiZY0iyA+PcnBZqX
         Neiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128319; x=1796733119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jxputENLIQE5K2P0nOitJG+KOSXqXckYb+Decxw3+m0=;
        b=zHzTjBkAxbs+9WxLq5GuvrlqdHV5uGswvCiDaa3/J91z1u8Jxl4J5oCTVKOv6FI55u
         5Xfbyp6y20PkHsaSVNTPgduL/xhiemVIDMVtCggDoj0zdWz8NnMEzxG9cTsVq/gmOlQw
         ocvUu+VR8Mxo+6XOlZAsQPqdAmKR3ZI/jyMF0p5VWG/pATmNqmySV8aWRv4wgA+wEyNi
         yVFP/GENMeqxmI3dtNhW4vplpcbVLMaXSuOdR6sf6Oppv7qLYaLXnwGe4JRfekJFczTi
         eVSfWQ8pbB4XiL8Y8OOMQTZ4QyLaovHEdU7TVa1vtHlcq17vtMyobUujyIgpwCm05Chc
         Yezw==
X-Forwarded-Encrypted: i=1; AL+hErHAd1g8BCU3XdcoBsvKuhbNpw0/4ALh9TSIPsdU9uihLHeZLZqT+1PawnfyJ3YoXf2OFLZHp0Iol1sDKghB@lists.infradead.org
X-Gm-Message-State: APuU4Z/k6C4p3zTB3v0lwlOsNnWKBcBgOD56oOW2893N6J4TD5Pt53Yi
	FBV1c412vvaLx6D6gGEAkNKYIydr/XigH9r3nogyL37K3KJi7VIEGcBk
X-Gm-Gg: AZFdTZe+UyQIZwZUBcUttYmqbddhgu1RNsCuCCO2jM13ytlfuL1Q6h6Nrlm7+ADQPjL
	sDAjinDVu6bbVMF5RxwxeVM2Y2xFYthcjXqnTL6TX/77f0vLmIG0Wrg4lBhl0P6SJpn3kqA2/Hs
	MumK/6kFyAn7EqYCHmsHGZMufDbePDIdx2i582F3tDmoI82t/HnrnbuJ8BI5Zqy3bINComUlCWR
	OL97d+UcWgDisuOFUsPlay2HP2oR7yoPvIVa3AqzmavXIXKqpYgHiw1D53X8jUNxBtwXEYaxO8r
	b9UMUG/wv25XxynL9AQY8VtBht4t1q46iHxaJOseOtFTSjKRL4g8xtVYkXH+gxQ8bEbehJPW9xs
	GD7MACld7BIyem0+btuxVJvj4WsiZSaG4HzLaZrCULFLzDvUXhbLBDrLYYT74UeBxhSgNCsWHic
	drEGTY+XzGBsJaAPO5CEu6qeUVkpC4UCYKbDBItsHduDFTB0vNv0CMusEuJeEipd2Hr5nk3N6B/
	yvyy47KEkgy0q+DTRzA8AH0FUh+FdsPFQ+CBEohC9nN6zHu5lm5MsnXj2OKQBtgLhwZNaxLvjW/
	V2sfifxg/GNDUxIEC3N1uMHvyoLD1LEKO+Fjw6/7WMXkkk3YA8LBFPd/y63hS4qQKZGt6m2q
X-Received: by 2002:a17:902:e88d:b0:2ef:e864:e0fd with SMTP id d9443c01a7336-2f03ef870f4mr391544985ad.5.1796128319469;
        Tue, 01 Dec 2026 04:31:59 -0800 (PST)
Received: from WIN-EMAETCAKUL0 ([101.94.236.74])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1215e2sm184324165ad.63.2026.12.01.04.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:31:59 -0800 (PST)
From: ZHENPENG YUAN <yuanzhenpeng210@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mmc: meson-mx-sdhc: add DMA bounce buffer support
Date: Tue,  1 Dec 2026 20:31:50 +0800
Message-ID: <20261201123150.105-1-yuanzhenpeng210@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <CAPx+jO_oAnJFY9hodP6gxPCD2ch0=+0MNXkKoJXz=3OzeAq+iQ@mail.gmail.com>
References: <20261031200925.3364-1-yuanzhenpeng210@gmail.com> <CAFBinCBo0C=KABcg5ueDTRSJhF9vmWnPwYHbaMGTOYppOsabwA@mail.gmail.com> <CAEDN0nDjYLE5hy7gVLQ3hv1WESVJQWgc7T_8aLqzRui036A-_A@mail.gmail.com> <CAEDN0nBEK5PvkV-eC11XHYG04Occgs6o9_9K67OZn+xtkh68yQ@mail.gmail.com> <CAFBinCCxfp65Fe0D1UnupghgiOkTB0-m=+L0kNSOUm7DzRFKcQ@mail.gmail.com> <CAPx+jO_oAnJFY9hodP6gxPCD2ch0=+0MNXkKoJXz=3OzeAq+iQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_043201_381948_07ECF5A5 
X-CRM114-Status: GOOD (  16.23  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 10, 2026 at 02:39:46PM +0100, Ulf Hansson wrote:
> On Sun, Nov 1, 2026 at 11:52 PM Martin Blumenstingl
> <martin.blumenstingl@googlemail.com> wrote:
> >
> > Let's wait for Ulf's feedback in the next few days if it's something
> > that should go into MMC core (either by default or opt-in) or if we
> > should keep it driver specific.
>
> I think I need to see an updated patch to see whether it makes sense
> to move this to the mmc core. And even it would, we can always apply
> it and make rework on top.

Hi Ulf and Martin,

First, please accept my apologies for taking so long to reply -- some
personal matters kept me away from following up sooner.

I have now prepared and posted an updated v2 series as a separate thread:
  [PATCH v2 0/2] mmc: meson-mx-sdhc: fix DMA error handling and add bounce buffer
  https://lore.kernel.org/r/<MESSAGE-ID-OF-V2-COVER-LETTER>

This v2 series addresses all the issues raised in this thread
(https://lore.kernel.org/linux-mmc/CAFBinCBo0C=KABcg5ueDTRSJhF9vmWnPwYHbaMGTOYppOsabwA@mail.gmail.com/T/#t):
- Patch 1/2 splits out and fixes the DMA error completion bug flagged by
  Sashiko (checking !cmd->error as well as !data->error, always unmapping
  DMA, propagating ready-poll failures, and keeping mapping errors local).
- Patch 2/2 provides the cleaned-up 128 KiB multi-segment bounce buffer
  using data->sg_len == 1 for direct DMA, devm_get_free_pages() with
  single-segment fallback, and bounded max_blk_count for SDIO, along with
  the MMC_CAP2_MERGE_CAPABLE comparison details.

Best regards,
Zhenpeng

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
