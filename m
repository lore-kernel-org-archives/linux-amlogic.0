Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E62F4606A31A
	for <linux-amlogic@archiver.kernel.org>; Sun, 20 Dec 2026 14:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KaTWYFYx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Ny5+YsNj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7hpgl4Xc76JGrBqcHU2O5/dLnJq8IO7xRwovjkNebzg=; b=KaTWYFYxLrCEsbNF5yGnHWXS2S
	6ggy8kFbjlmABV5IpxS4s10IZsUL0F3eWwKGl7lp5qJZc7lD+S59PPueIjrvjbdem1LSxpF2U9IOa
	dPj+Zqpa/lau519QRIXaF0mYTm0bvU4Gv3Qw+1QoS4Ibz4qK7ypfcqMGsSQ52RJjZL+HchK+NIHwu
	zfzBYpuISzs2wRlnVR2/j8oUfWZoXCS2P7BgWfhTEfmud7LtGO9p35isANMqqjgQ0VTSwvRp3lj1S
	BkQwni7eGM5xZm7P2CyX5BnZtGMmJllS3tGebjBkMqXHrNa+RapY9FGzDYcI9jgpRCH5sY29jXMzI
	N1JjiFNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfI5n-00000006LqT-1pEc;
	Sun, 20 Dec 2026 14:40:55 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfI5h-00000006LmL-339j
	for linux-amlogic@lists.infradead.org;
	Sun, 20 Dec 2026 14:40:53 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso543564f8f.3
        for <linux-amlogic@lists.infradead.org>; Sun, 20 Dec 2026 06:40:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797777648; x=1798382448; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qwPaiYYojEFoyBFdBJbK+kvpdEOiHSQvvb7ah3o5yYc=;
        b=Ny5+YsNjAHyU+WG2Q3droHKVdJe/NS4b6PZvoVaI37UxCjQQxPcPSw81r/NKFOsCcw
         0v5fyBp+Qq9WsgZwLMSovzV8AlLo+aWo5uiG1kAsCk0QcdJeKjU6aH6GrT1BgFJLTULJ
         sI2tkPYhREetP3KSYvI3vmLpTJWx+B9cG+W8g0qrzrZpopxW+czypM3wH6JY3rvGKMlL
         mVe3VOkSVUlU/HfDbLJTEGNzWnTEKHIvX7FRYj9wJW6Gk/ghsjD1da1WMhyCrGgL0sDr
         SfC47f46D0+69dBHu62QkCPjp51/A4VjBtMMOTqKPQJ8Fe84bAHNf48auhNYNbQp+0Ld
         6evg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777648; x=1798382448;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qwPaiYYojEFoyBFdBJbK+kvpdEOiHSQvvb7ah3o5yYc=;
        b=zSd3SooJWKeP/0eYFL5eLy/9sbKdffoKl1Uv6/Dw/qTWZj1yjLecjBDMM75U1RTzZf
         hAL4YZ9+wR+0K+AI/fft0avphkwf9phP9H1uz+xkWjSmy3NENbgliSlZMEHSy0f99jWN
         L0TfhpeJSYpLMXy8IvrK7+G3Ao3zF8E8+ZazJeElLBHakAz/vYuBBit4LG6MvB/6vbKh
         YlceyukK4SeOxttE38+1Gdje7M+kw/Q8j+z+uOpNjCrJ1dUzeoznENA8h0FkojES1XMf
         FIlwB57fj5rLO5KBOinGILBI9k3XjBQSKb2diWRXPV3lv8Q3y2ldE/L271E02xxJUAZ/
         Z5lA==
X-Forwarded-Encrypted: i=1; AL+hErGvz3cSb2OvddlfxCnS3pgGlyuUHuE/4jvzo4iPw2IygLbYhP0aJd4ohnXHEoAfVCFAdit7ONiVDDRI/CqP@lists.infradead.org
X-Gm-Message-State: AB4q+uEI0qW4BdhlCjrLAegd9vYPYF6y8US3z7kctCVmF/0Ju/Za/+Ph
	buLP3Ie/Vz3F8WmY1z6gcuw8aiLYD1wAbwiY4yhhcu3yfbK8BMnoYL0dgJbzvZF0SAA=
X-Gm-Gg: AZFdTZdtHqr/TNlzpSiYeRE179yRAoA6iRWhg7p2/x8PCKDF4J2q2OGuwobuLBcTWru
	dJUSdBgw45SL8JRHBDD3HdQzUk7Wn6L9XOnost5QyAKqa//PaWOpcJW4jgFAMEP7Z/3pVNBgI/m
	r6gNA307nw7h9TTs1l3TYl4Cg83QR1ZhHHh3DYGE79GF+RCIg2n+o3cDVbj1fu7/0zun79sX3R2
	FgCxbwhlV0R5GsNtW67PZdrrln4MxDgKE9M97bXj5sSQ6y6XF3z6kXjOsPfiSZ1eOvQGLT3H2kE
	t6F3AIDEg40/7apeo1jSqw0ZN4n+fXOlHqY+sJwkAm2TokMkc9o9nnMilmKjivo1grCGFBcW0g/
	jB0ZJ9HHc1glB2IjBTkFeg/0a70RttU4s5MK9ih5Nym7tAOsCSpSKioURGDkEFppYU6T815klDW
	CzpY8MMxRIlJiMBWEG16I/4WqYf2EzicbpZ3F+GG87miKUa7MxS+yKegfO9Helw3ES3m0Xk0a+P
	EG5pk310AfrKKsWJe44UqKdFvfI4HgkuWjOITx9cBs4Ff5+7K6zXzZuPdPzmZFxXCed/MX9fFY6
	ectkPz1lfXPglUj0yP2AkpfYZ0vV5jn9uD643VTZ4zDlFFGjCOF7IsDuyc0h4JdMVO0pnQ==
X-Received: by 2002:a05:6000:22c9:b0:4ed:fd2c:fe06 with SMTP id ffacd0b85a97d-4eef34a08famr7472361f8f.6.1797777647905;
        Sun, 20 Dec 2026 06:40:47 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm11053772f8f.57.2026.12.20.06.40.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:40:47 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: msingh2127@gmail.com, Neil Armstrong <neil.armstrong@linaro.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jian Hu <jian.hu@amlogic.com>
Cc: Kevin Hilman <khilman@baylibre.com>, Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>, Yu Tu <yu.tu@amlogic.com>,
 linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] clk: meson: Add Amlogic SC2 support
In-Reply-To: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com>
References: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com>
Date: Sun, 20 Dec 2026 15:40:46 +0100
Message-ID: <1jqzfc2exd.fsf@starbuckisacylon.baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_064049_781076_0221FB34 
X-CRM114-Status: GOOD (  16.81  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat 19 Dec 2026 at 11:02, Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org> wrote:

> The Amlogic SC2 (S905X4) shares the S4 clock register layout, but the
> Amlogic 5.4 vendor register map for SC2 lacks CLKCTRL_DEMOD_CLK_CTRL
> (0x200). Both the demodulator core and the external ADC clock use
> this register on S4.
>
> Reuse the S4 PLL provider and clock IDs. A separate SC2 peripheral
> clock table omits both clock paths and the demodulator bus gate while
> preserving the IDs of the remaining clocks.
>
> These two patches apply independently of the other SC2 series.
>
> Testing: Booted next-20261217 with the combined SC2 and thermal patches
> on a Jio JMSC200A (S905X4) into Debian 13.
> eMMC ran at 50 MHz and SDIO enumerated in SDR104 mode. The clock
> list contained neither demodulator nor ADC external clocks.
>
> Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
> builds, hardware tests and drafting these notes.

Being that close I suspect the ip are actually the same ip, just not
documented or implemented in the AML SDK. If it is not necessary, I'd
prefer to not add another match for this.

Jian, could you comment on this please ?

>
> ---
> Mayank Raut (2):
>       dt-bindings: clock: amlogic: Add SC2 PLL and peripherals clock controllers
>       clk: meson: s4: Add SC2 support
>
>  .../clock/amlogic,s4-peripherals-clkc.yaml         |   4 +-
>  .../bindings/clock/amlogic,s4-pll-clkc.yaml        |   4 +-
>  drivers/clk/meson/s4-peripherals.c                 | 243 +++++++++++++++++++++
>  drivers/clk/meson/s4-pll.c                         |   4 +
>  4 files changed, 253 insertions(+), 2 deletions(-)
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261219-sc2-clk-c3c16df667f7
>
> Best regards,
> --  
> Mayank Raut <msingh2127@gmail.com>
>
>
>
> _______________________________________________
> linux-amlogic mailing list
> linux-amlogic@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-amlogic

-- 
Jerome

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
