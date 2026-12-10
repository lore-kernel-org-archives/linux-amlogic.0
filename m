Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA742606A31A
	for <linux-amlogic@archiver.kernel.org>; Thu, 10 Dec 2026 21:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wfgfKwyP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=F/i+kT2E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Va10G2OKEb2vKJolVlcUT5LAmz1PcVDduTS4s/1kxEY=; b=wfgfKwyPXZ45f0WSwlqu7OCR+e
	VDDv0dIXnRKZjYvnD6YqJP6ca3ajjLI+JSoTxzAxv+ylUE6X0W8x7q0vclYEkksD+g59yi7QHnTJd
	PHQFARYF7PCCQ0HHBychVa8AQvglVfgXRhxalBErCrhJqlgj0OIypKUvpQCEVEpgacaeaI+qLIpwn
	AO77LWRY3LluhbF51IYImKfFXguaX5MnInAZhpF78/H0BkjHqFcNdTkXKsz1JFUg2u0W+I4EwCeT+
	azNYzIwqoE5rZJl3bnQ/aX21ZeDufbS8VL4SHSI7SbAYVlnxGUE1TGLFirzVBTUZrNMb38w26ROU4
	3iofJt8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblkC-0000000GhRx-1Qqd;
	Thu, 10 Dec 2026 21:32:04 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbljy-0000000GhMK-1YAR
	for linux-amlogic@lists.infradead.org;
	Thu, 10 Dec 2026 21:31:58 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso405545e9.2
        for <linux-amlogic@lists.infradead.org>; Thu, 10 Dec 2026 13:31:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796938308; x=1797543108; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+TmENWqo3tVSVLJMG4Rfieo08GMAVSk/jOVjqupyrFA=;
        b=F/i+kT2ETIn+Z7xSsHMduOmebTPk7JVttSBADFMhkE23MpxjLQ6wglUZaw2e44n/yT
         9jSgxwf1AHlplOhNvB/B4jI1UG7hwmvC/ZkaIGBY00JjqgF4Uq0Ag9ODvobCcKMmd+YU
         TyS1JwQBfFtd1mx+jfY2V2j6rb7fRI7aV5cGcTxk2n0fFf1ZjKhmZaexBGsypYExBjXH
         P7zoTK2BWA3pHb7RBbznHsHFTXEYtvf4/aeij4bGG9QVK68b/5tnCFWe2V/FlWPpvNGS
         xZC7c2sd6Tee46T6DDFUE1IwUH/VQcYGUPK6O8AxjkrBhxvOS9LFwXvYBSNzRtZuwTPc
         +sjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938308; x=1797543108;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+TmENWqo3tVSVLJMG4Rfieo08GMAVSk/jOVjqupyrFA=;
        b=ERtudPz4dvR7znvdu2/TS8v5dbYrC9sVsjVKymXDBy/tUHQh5DGgNk8ZqYDNf3GfWI
         afh8W3ViUVDd7Nd6X2JgsBOPIE3ML7SI396g9A+vVTJ0ws3IKEhPdnXqgtmIeynLCxen
         wwZyfx7QZPwQaabhYJhHOWzNTv7jiYtQpU3J8qVSgkmfvPNjTkwtrHXKMIH60bgVSo7W
         WsEmLG18XtgAU8hohKFgzEHyuf0FW5Sf6lnF/jH+zMTCkOMeQ0ogm93UKKGFCS4WZrZ1
         pIBPSeqAb+Z8TehnoYAYArFvWv/N+5Q+louK86d2FC/Wj3qziaOPRysWhniFqU9KIQvC
         vJbw==
X-Gm-Message-State: APuU4Z/HoN+08Jpa9KBgx1uy6al8dvqYXR9mVyY/DLAvTX3aJY6Fv/vu
	rLgn4MjI+vzWgoweEf50SM9qkr7jHCtA7Ffct5P43UAIBQaBM9FaXDu7kNFIxU/XiCk=
X-Gm-Gg: AZFdTZeRwoTLpJVJQ+PkvWykCJ5GB0Rdo7U0z/4vM5vVTPepTzsKdvCVxADCybT8uMO
	vGbwi81E9jkzJOi4OQin97sB/L3Sk4B6C92sAKjyflNzFd++BOHPQHmGGcDHhgxKF4/un5aN7Un
	RL42wY2WOGJYrNuA5B4/GfZ6jaQyWdJs9CSgb2ZxF1241u8QsxcSXNg3y8kWPWIkG8kxhmEHHnF
	r2dgFKxlncGIlmj0WjzOgj+A/1bjcVDLAZ26LqcxC/8wKaiIzGJmBml1Am/5Oc/jKKKl5lJHOpl
	vEHg0AFSdfk8q3Ph0f6EgXoP2GQo9ykyJ2vZ4MNAUH/FdsUEYBQytqKnDBvoSlsNbVtr1+DnTsA
	hVyH/2gsSCGjiAI0K9UGtD+pPJ+ll3Dt3EkyUxhZe/f8If0W3dXovEWmL+4aFObtywRHn4jild5
	wkc60p3Hn9hM00KLnOlQVa0EqGvA51YWRvSx3mh+td1/dMH8hNZlTfGY0Cp1+fv3DQbaZ6fB57X
	kIm+cJOStpkxykGNFtWrZ1/XnHEN+N+GRhgXT4Qi9j3Ut8Gjz54Z+hwWDfVEgh0uyzf3/wzX839
	n2E3xy74K2cQv0Nl85dAnTiqU7z9AwgnmWjnHofQp1YCA3d7UxjJYLGcDYl3KgUG7wo6yD1m+V2
	z23I8g6zwc5LWtfWw037aK5RMxdAZY0xLfdG7GjinDKfBq478eRZGNOBI9g==
X-Received: by 2002:a05:600c:4f16:b0:49f:ce78:356d with SMTP id 5b1f17b1804b1-4bc27a40fa6mr11642565e9.30.1796938308335;
        Thu, 10 Dec 2026 13:31:48 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27d31477sm12359695e9.1.2026.12.10.13.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:31:47 -0800 (PST)
Date: Thu, 10 Dec 2026 22:31:42 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
	robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
Subject: Re: [PATCH v2 3/3] arm64: dts: amlogic: s7: add the peripherals
 clock controller
Message-ID: <axsXpfD46zosYyKA@macbook.tail959722.ts.net>
References: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
 <20261210-upstream-s7-clk-dt-v2-3-1b6840d5905d@baylibre.com>
 <sashiko-outbox-261426@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-261426@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_133151_537581_935E0499 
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 15:19:36 +0100, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] arm64: dts: amlogic: s7: clkc_periphs gates unclaimed uart_b
>   bus clock
> --

[...] 

> [Severity: High]
> Can adding clkc_periphs without updating uart_b's pclk cause
> clk_disable_unused() to gate off the active console UART and hang S7 boards
> at late boot?

Almost. Actually on S7 the console doesn't actually die because the
firmware keeps the bus gates enabled in a way Linux can't override
but agree that the DT should describe the real pclk anyway. I'll add a
separate patch for it in v3.

--
Carlo Caione

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
