Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E1060A2617
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 15:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=on/d0bLk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MS6IM9dJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jhCEDxz1HcG3LpU6YSJLnpKiJPieTSdA+gokYK/KAnw=; b=on/d0bLkZuW4bJxywopHYQnsxJ
	/5Fcn8caAeTf6cmSExq3mFU0zsgr+24Y4MkUdh656rv8z8R582/GvlnsJJBs6noaQyhSsUiSJ6SdH
	mwyzBX9UgpWqKwRtCx7saRKKUZ6nr+dmKNtVrtOWRxJtX0sIl7Jq2YW+K+0WEbCTQKFdFZDo20PbD
	l3vhfkVwITgrpyZDdzCk9Qo1xcgDBamaCZoARG93d0MAhZAz7SfeQTB2cjzdSLLfuViOrI3xoxyOm
	vBCCTrjiGQIVKZGw+rbxs5kbYHe7/yanRPQgZhxLb7r+vRJUTtlOq/+7b3s6dHUgAJmz/iQJ0FRg1
	UvufG+bA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8mH-0000000F8h6-0QkM;
	Thu, 03 Dec 2026 15:31:21 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8mA-0000000F8Yr-34Kl
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 15:31:16 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-48e3b22e971so7457537f8f.0
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 07:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311873; x=1796916673; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bKA4FShNggEuCGsT1ACFR4DgluZT2T8F1eE+pCjvhmw=;
        b=MS6IM9dJ5AJjVvb+nyvw8JJghUF+t7+2KulKTTa/NzyxficINuRvrE0VXGFjNZlL2N
         sAGQQ7Q50BI0dYdx6n4CDTfrRU1rQrSbfqyhk8LTS4B300THmb8utXcikBqqevVA0xrk
         2J+nJjMHuQuyCM+K9lT8aazlfwxF02IgYg+GLQWYoUz+ITCwSlAYz3JKgUltBheoG9BZ
         B1mTTEhSYgdoeeGIZOkE74FmdMkxlqTAf3onsUW9RHaBZLmEGWa3L4Hm9B7Rv7s8GdgG
         g3W20FLIA+H/rxaOMuDuALqBlzqS61Chq7c1qbqZ9CNxt71M5K0ifjaKmMNirpFSMyQ9
         cN7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311873; x=1796916673;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bKA4FShNggEuCGsT1ACFR4DgluZT2T8F1eE+pCjvhmw=;
        b=K+9WEHuzeAccC5pb0eBW/f1KWEIJSQ1Udn0Gc3BXjafC+W7VvYtFqSTv7jSfK6HVUQ
         YUvMl8Onuo4A7xSmfbw7V4v7VUSXuDrZ36pRrW5F84SnXEXmCRYtPo86DZMf7lj+qv3U
         1IUrLeetLSqnEFFc/yiSICV1yLFd6sOhH8l49ack9fYx1IfLCvp90WttgqDXSlCAqKnJ
         NJmyKgqsQ3YJa3i/pBT/W4Q+ceyE6bXTsiawm7hidCQDIU2SWMAiIKdy+CyjEnmXdUx7
         aHizwgdJmIyafBnsuynUuDwg8hyM8T1TVetFgjZJ+4RKzBN9IJelk7b7T7fHZFrdeR4D
         PDDA==
X-Forwarded-Encrypted: i=1; AL+hErGUVBrIEUZHvqeZvmGBo0XDdyR2Gea3tsTSnUR7pr3s9r6/fItzNdpYnSAKLPurSwTU6+PYtwKTCqPH0a3I@lists.infradead.org
X-Gm-Message-State: APuU4Z9NW6EWNZQ7IN9A4eEoypBFntV4IelQY+3yYOdJ18c+0nF6cTnc
	Iu5MOaw1D8F1ubGQB0DCuxOjX6wtFpnoPLl937pwiZ2jw/RATvBZvIX0HJjJwGjD+5w=
X-Gm-Gg: AZFdTZcEAzNzNq5VREXOBCGSQgqSUjnnQesPiD2iKrUNCCtiBkT/rGIrUAcZEfLguVQ
	NlRKKWqCYZXVv+uRh9ul25Wv9r3lKhxX0zoxSDzd96hFTTAIzA+XaanlagUZ2EnlpJz4bWqlo8l
	Aph31N+A6arjsywI8McPv+B84IHdIcarkfqSgPE1nJIowFNenaB0fatofWH7DUyuK0N0B2hNrKu
	sCTWBTub+ptbzJRITu+RwUJNm4OEf12AvUR258APk10AWkXnSfGi3evjoOluZMOyLKwmaX6tJMA
	o1hQ/NY3alMWutVG28EL4MpoK8aRUPW+bxa4xVGO5K6PRtZ2XWl9PjIRhOClUb3NrhnrTAsrNPN
	OsDpUICB0wkeNFHmYyL/+uYFmiwcD4qUcmtAGd1BmH16DjcrbyMwIwAfonGBvHtFMvc6yKEUSuE
	6VyriaUsevxErWPQvaz0MOxY+uYDa3G7R9drGqgTiC1N2lvoJGonEZPczJWSYUKGgHdFhy4KB3q
	hG5PurrUqKsDo32IzmfR+5uTEctWZRc0PM4UuhaMwFzZioaSlNZj7cQ2Fdd93kalpV37JVac2yV
	Yhrv4nzFnSi/H/FDTEaIucpVrqT61jRPxVUV3G++TjLKbdHY
X-Received: by 2002:a05:6000:2406:b0:4af:e519:ccd1 with SMTP id ffacd0b85a97d-4afe519ced4mr83222362f8f.49.1796311872940;
        Thu, 03 Dec 2026 07:31:12 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85991912f8f.2.2026.12.03.07.31.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH RFC RFT v3 06/13] clk: meson: c3: Model the PLL
 pre-divider as a divider clock
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261201-meson_refactor_n-v3-6-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-6-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186463.3767986.6102748928711133805.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1319; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=9jcEggjr/MQk91nAXdJ9/3kwADof3BGwaI4IZFqxE4s=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3VaxSj945S3UP2oK7GgrK0pafvrGRSel8LmfQySCn
 9ll6/F0lLIwiHExyIopstRwV4u/k9T6Mmu6zm2YOaxMIEMYuDgFYCLz7zEyLBPf/jRZ9edB1QXa
 +5ss7gjnOPfcXHWE9/jOvKqkyt/NQQz/3bTTr7LtuHRm75vKEmdtha0+4ZsTf298YXpiVkZhUMJ
 dXgA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_073114_792189_B4FD39E9 
X-CRM114-Status: GOOD (  16.22  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
> 
> Model it as a regular divider clock and make it the parent of the DCO.
> 
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
> ---
>  drivers/clk/meson/c3-pll.c | 97 ++++++++++++++++++++++++++++++++++++----------
>  1 file changed, 76 insertions(+), 21 deletions(-)
>
> diff --git a/drivers/clk/meson/c3-pll.c b/drivers/clk/meson/c3-pll.c
> index dd047d17488c..984f43f1c76c 100644
> --- a/drivers/clk/meson/c3-pll.c
> +++ b/drivers/clk/meson/c3-pll.c
> @@ -230,6 +230,34 @@ static struct clk_regmap c3_fclk_div7 = {
>  	},
>  };
>  
> +/* Force the pre-divider at 1 to minimize PLL jitter */
> +static const struct clk_div_table c3_pll_prediv_div_table[] = {
> +	{ .val = 1, .div = 1 },
> +	{ /* sentinel */ }
> +};
> +
> +static struct clk_regmap c3_gp0_prediv = {
> +	.data = &(struct clk_regmap_div_data) {
> +		.offset = ANACTRL_GP0PLL_CTRL0,
> +		.shift	= 10,
> +		.width	= 5,
> +		.table	= c3_pll_prediv_div_table,
> +		/*
> +		 * CLK_DIVIDER_INVALID_ZERO to report 0 Hz during registration.
> +		 * The same applies below.
> +		 */

Paraphrasing the flag doc. useless

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>

-- 
Jerome


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
