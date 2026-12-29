Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D33CA606A335
	for <linux-amlogic@archiver.kernel.org>; Tue, 29 Dec 2026 13:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zkIduLy1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=E7JCi75s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lnXsXuCUPcONAt2vYrI61gd/RldZwlUph0n+3hw0ivs=; b=zkIduLy15VTCv+Gba67MSwl4fM
	BdjIzizp2KKNM3fFLr5gL2xLeRYAllqX/tX/1BT7eQTPVpfikEkZjKIoudnt4cL8bEEciopypeMUn
	lnokxnePQX1XPJxjTZWn4PQZkeAX74Y6aGiO3fbpF7jLdcHT53qPFlTK1yM1ErmG3sUiNpRN7yMAC
	BZOQ6zndBAqf0wxSC6YbgA9F4/Di/CEB0sSGWp0cMWTtqV8aJEJuOyAaRXGM1EGGwZg7craKCbS0+
	CD69Z7GINQMdJo7NayCuXUlkYgThqctEmJxuvmjsOiR/gZzfbK5/dDlCOUVM/BmKIk2EiKWGNbCUH
	8pehAtyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXIo-000000040Yw-306M;
	Tue, 29 Dec 2026 13:31:46 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXIl-000000040YM-3kmY
	for linux-amlogic@lists.infradead.org;
	Tue, 29 Dec 2026 13:31:45 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so50463235e9.3
        for <linux-amlogic@lists.infradead.org>; Tue, 29 Dec 2026 05:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798551102; x=1799155902; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qLPMOtGwNO/B3QUWhs7yNPBH9ecl84iWzZXnqvLgFyI=;
        b=E7JCi75selawp6L3IKjPizuJztylfPvFRK8yitymKFrSAY0NXq405cqUajh0LibyGX
         +cYqppTLJ2Hm8IlEIFlKswUIV3IukRkZpEOmnH0LUVFMYauEhz4b2g3OZbAAaJ9HLLse
         bnFoy+lhPURgoqz/Hxc3hXHkk3cOpjSLxnWh+NmCnJoQ/2w926x2TpEVt/APq9L0+sVo
         TB9RpcbQaR98yxomhJvJEI8gc8ho5Mpek8X/zZD1cFf4b9kvdtKjp38hvNQ0sZLxrRNI
         9zJW5m22tctvs4QiurkXn4njhdPELm9OvAY6fUXDwHZawTxAWlLKQOyqLyI3Bp75O28S
         3nlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551102; x=1799155902;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qLPMOtGwNO/B3QUWhs7yNPBH9ecl84iWzZXnqvLgFyI=;
        b=DDJJcZxp0/ka1+/satMt9nmMX1GcKGc3P6hJmf4ajUbhhiylxUEuJHpd9uGLhg4c0o
         qN6wC3pCuQXFXmEPnR9I9AdwWEZHIvqpJObqlDsHuOWhhFJxIL05QDgCB7tAKUbH1n+V
         QoIT9Kt4/N0TR5kUrm/PJQjy2eKqPER0oEGuIHYLaS2Ar9I8N1bHzOZ5ZxvPGSdRP9BR
         aiPt6i0cU5PwDbqOFxFeeSAlWP2BHl+ydSSGvNSceUgatPKzpuN/6yNasgYIeYfSYUVT
         CZonAwKz9IArh9cYlrzj1MYkcaNBsZtMIobWceS/WIsYgJDumn49ZkR9R//Pjs+o+7x3
         S9kQ==
X-Forwarded-Encrypted: i=1; AL+hErFXgnb2A/zWZtX6odDG6VczEiBS9LWaaFJb9UzRU/5tkMHVpEOi60E+NYa1IjGcaWbBkqLcowDB6tViq1LO@lists.infradead.org
X-Gm-Message-State: AB4q+uFIQFhV9a1EzDSr4+VJGaRp/pdipZib45fDhK5IY58QsQPWyPUV
	W5hfuTi1yC5+e/GOfQkP67kgpAW88Ei9ffHYdXD3GRQXNrzOGfvGi720CihgEXmLWvo=
X-Gm-Gg: AZFdTZdi9d8pZXKhMbsI3FH5vW4CIjVbyntViHdMyJkHw+9goTiknb2d2Ms/VgSPwBe
	QT2Zy62smZAo1X9IiicPYH/asf221+bZSFiHvFwXaoypQmZS38jrO1SxExZiKtpcvHrzgHhO4oU
	y8OHBz7861qHgi+3ogmk1QGxtqmUQjNbZd7TrefdF27ZNpms+cp16ZEJBjZTLFw7OrZN5dMni//
	sLfis+cuyapd8WMdLj5v7j2CVB9q3hBoV6SDmATqht5WSiDZLvVNz4vlVM0G35akI+5frCdfTrd
	n3ZnJbZU3GPTNliS7DKOes5/vjc4Talmdub9NB0GQuUPhyc014jC9hVS5ZE/Qc6ucpX+o/fQxiu
	wJdLoTazDHZOl12/3WhIDm/mHCAgBKRNP0XWAHxLht4GLHcz/n2ILRbz6fOcmKQgA/Y08jw7Oii
	jM7eoun6hUqYzmzTupso3TDVGVzCPaCtNFokOjJ3hyYQVcAuXycnry9NGRfoSJy4LQuFxrX7ygo
	oZ2/BHWCO4Fr9aw4YHAxij6+nhhrIqD1LdqiEIqiV68d8n3RDxpVN5xCYpRtVxSu7rFJcBs7Fjs
	YDyy/Hg2sbFMG+X9OvBgPYg2ME6OCdRz2BN1vSmPDZvyKmS545wqEobXA5R0VVNfjg40jAF05KK
	yH3ji7hqjBmpcaWrmQ/iG5L6xAN/LhN0cFXT2EboLFN5LDNNajX0yesFU2g==
X-Received: by 2002:a05:600c:8715:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bdcf8be67fmr348692855e9.29.1798551102042;
        Tue, 29 Dec 2026 05:31:42 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm840441995e9.13.2026.12.29.05.31.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:31:41 -0800 (PST)
Date: Tue, 29 Dec 2026 14:31:40 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, 
	Jerome Brunet <jbrunet@baylibre.com>, Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH 1/4] ASoC: dt-bindings: amlogic,axg-fifo: Add S7 TODDR
Message-ID: <azOxKofVyLIcSo4v@macbook.tail959722.ts.net>
References: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
 <20261229-upstream-s7-audio-asoc-v1-1-b92dba53f52e@baylibre.com>
 <sashiko-outbox-291459@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-291459@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_053143_942875_035F35CC 
X-CRM114-Status: UNSURE (   7.69  )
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
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 11:52:41 +0100, sashiko-bot@kernel.org wrote:

...
> [Severity: Medium]
> Should amlogic,s7-toddr require the amlogic,axg-toddr fallback compatible?

Sashiko is right in a way here because the AXG settings can't drive the
S7 TODDR. I added it as a fallback because the AXG sound card uses it to
find the capture FIFOs (as it already does for G12A and SM1 though).

Unless someone objects in v2 I will make amlogic,s7-toddr standalone and
match it directly in axg-card.c.

Ciao,

--
Carlo Caione

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
