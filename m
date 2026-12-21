Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50992606A31A
	for <linux-amlogic@archiver.kernel.org>; Mon, 21 Dec 2026 12:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3/37jGAK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tDDzta9v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ymc9s9bksjHV1VpuCdUu/4uD7Ia2kCcCstOuFyF9+hI=; b=3/37jGAKUuVIZ94DzK3GHVRWMW
	11zWjdx34KiXgetKgwMR8noJBqDET9+JA53rjDBLCMjq6ju06SUBt31ROQjqoYchusLmFRUPkMT9H
	o64Xa3TE6y7achUHErLOvBVAcbhwz+ckY4Ozz4rSR+gSn4kokarjAfLVzgMVA/CtdqwYXarHZEVa6
	5kj5SpdbE+5MeZz5+OXavAQCN7rDyIGrXHBL4iJRPiuyvuRnjaoUImHJLTt9zdzlyuk6p50C5p7fO
	UUj0Iawgfig+KbGsRtgfVVfdsV7vMG5IDjZGNozWsaapabZ+kSB4BOm3Q+ucu9U64iaFLjMSYs+37
	P7f6IGyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfciM-000000080hK-1kOi;
	Mon, 21 Dec 2026 12:42:06 +0000
Received: from mail-qv1-xf32.google.com ([2607:f8b0:4864:20::f32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfciJ-000000080gW-3UtP
	for linux-amlogic@lists.infradead.org;
	Mon, 21 Dec 2026 12:42:05 +0000
Received: by mail-qv1-xf32.google.com with SMTP id 6a1803df08f44-9247fef930aso2015426d6.1
        for <linux-amlogic@lists.infradead.org>; Mon, 21 Dec 2026 04:42:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797856922; cv=none;
        d=google.com; s=arc-20260327;
        b=WKAb/hVQ6Xe5/eHXv1r/TbTue8JVAZWeXvdSeayvP7lyR3zDnjDFO5VDzAVru/qsKH
         fHPh5AoLCkRfYNItokmDpzpUztb18/Y8XgTDaBZYJM6SPbRjYVPWI5ystkhOZuvaohD5
         zbv1VPSZrUyhquxbGSn66/R9IXAFDhqld32ZeiWycI9jeujlNWvlxtkfo6deKTVntXBX
         0ptCqqrvrJx6jiw7AcQ7IsjlIqBnbF+rS8ATXq78EbgA+cr1l7qK1ihfGPHyn0+XZPwC
         kR4hKy39Kjgwvoq22Lz07n6ZkcIY6JbJ5WyD5Tt3RD0wpBjpk1Wb57wX7fL58p/QqbSS
         KJQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=kZsgPRVWyQ5lhGh+vrjSXkDJNgd8BpvA5umS/7UnnHE=;
        fh=Ox91+dJ5wY1kWTJZQWtu0/S7tEOkVWsJy6SEh+VcW5A=;
        b=Q/3w78aXJ2khHtOho5VgFM2R5vpXYHGjhrBD1aw+5j9mPoa2+8NN6YbiQnr2yQbZZY
         dyQi2qKYUMPhFl6YTGxF7kYCRFl8qWOiVkPkoePmvEgzIz2Awfy2LVl6hkYxIOe+we24
         jc8I4gqG7aouYjXa3oPlZwfR3ZLVLcFqDNC282mYWebe7yCd35VLX9xEf+zlGjJBLmNZ
         HNVQbbX0rC87Q2d2e4Pa5CrjHiDAKbVQgmDl25ZDB8BObl1u1E9vemAPceXcGqNqSUDF
         6OumsDswCDYglvjBVSRjNugLdPsRj4Y1gvIZy8NVVhPqEzuqu8lD1CjvKC91KBYrSxRF
         WZOw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797856922; x=1798461722; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kZsgPRVWyQ5lhGh+vrjSXkDJNgd8BpvA5umS/7UnnHE=;
        b=tDDzta9vabbONhQjlSnSFWTikCo7ywamNFoqp5+LXbDAxD8M5tCTAy2hLMBIyA6NH0
         t1T/qgrfzH8yToPuuPQ3VA2OSErk2A000WeSMBBLatOUuZ5Ac5XIceQeIwM3vMgAvjEt
         E4VQ4P3jAo1j4hCBuKSJ2JPCrVkTNcnVruKPk/YkSUfEjwAXdJEmiqyrvazaO6XFsJ8o
         wHdkFIobQFpWyz0RfIB0l81U4dlXSReHOawoGPhforN8pumd9gBDZBvKk8cgyvDBOv+k
         nabUrs8wFuN9p5l6VRMS7RFidGNq7Iabo5CED3xor9IQJZCF1WyhHG/6UrJQjuQK36pY
         9K4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856922; x=1798461722;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kZsgPRVWyQ5lhGh+vrjSXkDJNgd8BpvA5umS/7UnnHE=;
        b=hQihQcUzPxELhP9wkEteeIlT/XXby6Ml5oVEsWkIof24a9lAuNIY4xwCUdrfFQ3rHL
         cM3qw54EfmwF4WedPUz2xBymXpaxKg5TqDCwlfRvlPtp+4WEKsLwJiU77YiUDjDUv5ER
         msZQ77ooFvey2x8k53vM1a1q4Jk2711VDvuVxka8jIUHlQ8UHylB6ZUK10flSOxrz0h0
         ix6G22KE+69eeUfPtdBFLDzYm369Q8JIgLrGgOCALBlXrh3fglNy0RRMzOH74d9DfEis
         3IsO6yu/IKcoCtFgrtVcaNW9ntEhd/+KDdoQ1FoMeBcD80PMRKW9UVdGnsFs83DlU207
         iy0g==
X-Forwarded-Encrypted: i=1; AL+hErHDS1w7vcByS1ohBZ6gfCoiIp6THREibY3HpK37fwena/xL35qLbmsUvq/bzd/F8FQC2HqoCa4c4J6iwJT7@lists.infradead.org
X-Gm-Message-State: AB4q+uF/9Kd5gb2KW3Lh/dL46DQtcsdS0xWgdSdjLvRWKlE/X4t1MGas
	iJNrYS3K7QbDZ0WAA5Z4htL/boyQu7pH1UkHWK0KjhE4pTq0HaiOZNeYdfU6dj7xRTgqGeW2G2f
	4XQi4+pwyLrbKpOCrIvvh0X2YDuORXnw=
X-Gm-Gg: AZFdTZd7xBahgPR+7X6S17slPI9IWKxPhRMZasdPhonVNev4QXQ+ZDY2FW1jCTXGs3V
	RQljmUUduAOiXeEjZd2mJyX4t3miG+25I48xJAxZ2RHnOyH/xvsJ9NZoJp6ECDZrh/RHq4Tqw40
	TVOZozjridjhosTH52jrTFXfUuS0ZkC6gyCR/7KbzhyUmnzFWRHY/VzKs60Lf0LRiEb/BXqxAAy
	CS9gHJ1tQl1uWkN2FLBTZwdiMyGoEONES3hqxFofPOK0Hck4LGRbjbw2z4FxnXPSMqAu/q8RqvH
	dv/AxMMLMLRkPgwS6IbBO4u696dRJsTn5HM5bwudRmeUj2JKF6SgUEFOtLCIShvFV6BUnckJnm9
	ocszGxiivVR1ASqQ1MckHQmaLkj5IxZL868hxkelAtsPk+8ovuHRgRpZxoRCABv4m1Pvk1cbHOn
	XjzA==
X-Received: by 2002:a05:6214:400e:b0:921:d284:4340 with SMTP id
 6a1803df08f44-92471bbf10dmr179632846d6.3.1797856922482; Mon, 21 Dec 2026
 04:42:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com> <1jqzfc2exd.fsf@starbuckisacylon.baylibre.com>
 <CAEsGsFkTZiFM98McBHi2SJqmS_NOCCq=sDq-KZhAUSBYdEJi4A@mail.gmail.com> <e6eac847-05cb-4488-af21-0c9c62e297bf@amlogic.com>
In-Reply-To: <e6eac847-05cb-4488-af21-0c9c62e297bf@amlogic.com>
From: Mayank Raut <msingh2127@gmail.com>
Date: Mon, 21 Dec 2026 18:11:51 +0530
X-Gm-Features: Aa3M54qfZDU95bcczBQjJb5ElaHNudHy83JnWBO97H1mJjPYDZE6MS-h2YCT6JY
Message-ID: <CAEsGsFnzw3VU_bUnrABpxLD3zD8zVYiPEz8YSh-TyP-jb4EafQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] clk: meson: Add Amlogic SC2 support
To: Jian Hu <jian.hu@amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Kevin Hilman <khilman@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Yu Tu <yu.tu@amlogic.com>, 
	linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_044203_893265_9881BFC4 
X-CRM114-Status: UNSURE (   7.86  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jian, Jerome,

> So the two controllers cannot just share one set of clock data; sc2
> needs its own data while reusing the common code

Thanks, Jian, for comparing the two controllers. I'll keep separate
SC2 match data for both controllers and reuse the common clock
definitions where they match.

In particular, v1 incorrectly reuses the S4 HiFi PLL fractional base
of 100000. I'll use 2^17 for SC2 and check the system gates against
your list. I'll also drop the HDCP clocks from the SC2 table.

One detail I'd like to confirm: the SC2 vendor driver still lists an
HDCP22 gate at CLKCTRL_SYS_CLK_EN0_REG2 bit 10 [1]. Is that bit
unused on SC2, or does it gate a different block?

[1] https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3826944a9160b6e9b8cc883d9696bc516f4cf019/drivers/clk/meson/sc2.c#5432

Thanks,
Mayank

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
