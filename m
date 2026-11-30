Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD73606A31C
	for <linux-amlogic@archiver.kernel.org>; Mon, 30 Nov 2026 08:37:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B1psHpvv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XlmnEDSB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wcTJItyzxY3EyrrBzcr/AYJCR5D7X6QOCbE84shVB9w=; b=B1psHpvvVVyUjr+O24UST2ww++
	NxxTVLdkhSngwNh6D/Ohd7fmF3btUhNyhWt25QEKMSNX1qfKspAzsatBBkDViiYswFTmrx8gRzQ7v
	8jkM/Kmt4sHnb4SA+whhlUDfUv+O09+oGYlGZAtq6iuH2ilrRQSYz+uLC3QwR4jkbsB42QewJmCky
	zB3Rplw/OJmX7dvknyN/YZc4VJ3EOqKmaXyQPTqoqheNDR32Qqx1Mu2qgQJ6E6PWUhYVXy6y3CSok
	IfwLRenw3iwQcu/DrQnQNth7t2krYv1BLwamemR7gy54BYnbqe5Oj5Zlc1NmBLU35hi+55w0E30Sf
	M8KX6yBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwtD-00000003mjV-1ViJ;
	Mon, 30 Nov 2026 08:37:35 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwtB-00000003mht-1WL5
	for linux-amlogic@lists.infradead.org;
	Mon, 30 Nov 2026 08:37:34 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bb61185057so64176615e9.1
        for <linux-amlogic@lists.infradead.org>; Mon, 30 Nov 2026 00:37:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796027851; x=1796632651; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3PKF9zLjK1ei6TadSCuL6gnBy4/qQ30Ce+1luqlrT+o=;
        b=XlmnEDSBEfaBadq/WpzDkUJgHxJd8F4g8Swy6BWVde86TkWHsfq4+Mg/4oQOH72lT2
         4mH/l8pSvDD2Vh1b62q17f++N8Wh5L/w57Qp0SWK9+3ZwJwP+UZUnWCUYVURdNb/geea
         3ZYLNzzZni2U1v6wYFQ3XMT0uyWczGHE99qjLCjZyJsspmYN0TJBAzMzfIlOfNIs3Arc
         hcSqG7t7NpSk2Qz5QTzWvbxqieic/RXF9AB92mU60tTDhA0bT+Cea1LIZ5ilhvaei2VC
         TvxXKL5+JPM2htVge1fjYKvph5ehXenLT60CYav07Icfo3RDxlHwJMVqdk65UWAmxdRq
         AFvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027851; x=1796632651;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3PKF9zLjK1ei6TadSCuL6gnBy4/qQ30Ce+1luqlrT+o=;
        b=04NA10gsSbWv8LOxfAnVA6dWmZxtEi2KcH7F8gAc2AcYVXIwsq3/d3ON0XW9VzRTss
         uUBo8EnrojeBkZYqYQ32iLGeN8k5yVqEvarF4aU501TGriW85f7gzek2HDaJmxtdle6b
         vi7gz/sG1nskoPxNQDRFDa/fee5gzcH28mbr72J0jse8Pg5g/DSPOVwstZW39gj3TM4L
         FDkZUZxgJRQi1cHf8IIY4JKZDegyQNyP9bV6OUh2q/+nLTgUkSrTqyubOWR6288y+mnP
         Vm30w8+UtCXjJpbcEkzAXo82RKQB15VSn/LPiZ+cZeBDf0uR2v0SCDJHhM3uN3CV9GPC
         QOSg==
X-Forwarded-Encrypted: i=1; AL+hErHERSRGvZrmhTqlMb1/BS2QdVvaMNtvavJYJVTrSRE+XLooI+KMIgVBBk+E4ToSaOAsT55jgy8cKtM0Fdk4@lists.infradead.org
X-Gm-Message-State: APuU4Z8z3nL7k+yRvtMDEtgs2CXxlz1OBqqMxVtf9gbQsmPkjTOG2q7R
	LjuRb17nx+qKYrMx3xOQaGpDD/FQBFgh7XXfochKe93UsyXJD4yvNlk7SoR4bVdZiVw=
X-Gm-Gg: AZFdTZeZ+mHYKHAy4QG6LoBJ9RXlGsgJ4op/8DKV0KrOcEr1kYgk8fFFFtZppyQcukQ
	qcyaJX3xnumRqK9e/AgnPfgefGwh1EijgvOEdnzEvMjl0W9Bm4Jn1C0W8Y5O3aPxFgK6sYI0Hg5
	Cr+hy+kzcuOpyCpl2eNYOGnR3mNtkaX/rku+z4Rbt0VMHeMH4NF1Ff8blV+VTKkjtd4gyMcOjGs
	EvUJhLdOp9Jex5AvBKR/dwLGMO0nsXxAXBwSmO6Z70Ro8r/b4LRa5wDe/1RAfDB4UIVz9i4Foep
	8p9hrkBehdqqtgXCg4d3vue1wpjDpZwXQQT1uK/3taoTvArNoLl1K8GlUAXTfXvaGEvZhCzagHX
	trG0FnzdwCESzI0kJ78lUtBYxywWUbwzQt9oUkHDc4oVg3S+qYAm9DAfnaPvDW9JGJAklCjd0X2
	Ym06qIKD+keQAPZ0xxHLAtK6cPMXSUCIrIIf1XB4bu9S3Cc6d7vOlvFCB8eAklzY/sPkFNfP1GQ
	7l4lyMNxXee6ealeC+0XjJTyuH4W8PQYYtwBKOKMobOv5u25Xca756X2VdEu4il3+M5DCADzCEg
	cU4ekp6f0qVXK877WBkhOw0ITrMy+uWweIvFfRkMb+kHuU26Who=
X-Received: by 2002:a05:600c:4f07:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bb88804d58mr749435125e9.9.1796027850962;
        Mon, 30 Nov 2026 00:37:30 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm752977225e9.0.2026.11.30.00.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:37:30 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jianxin Pan <jianxin.pan@amlogic.com>, Ulf Hansson <ulfh@kernel.org>, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org
In-Reply-To: <20260722-a9-pm-v1-0-1fe20a44bf2d@amlogic.com>
References: <20260722-a9-pm-v1-0-1fe20a44bf2d@amlogic.com>
Subject: Re: (subset) [PATCH 0/3] Power: Add power domain for A9
Message-Id: <179602785027.1116420.12436969011085611399.b4-ty@b4>
Date: Mon, 30 Nov 2026 09:37:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_003733_433910_D2C5A97F 
X-CRM114-Status: UNSURE (   9.63  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Wed, 22 Jul 2026 08:39:30 +0000, Xianwei Zhao wrote:
> Add power controller driver support for Amlogic A9 SoC.

Thanks, Applied to https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git (v7.5/arm64-dt)

[3/3] arm64: dts: amlogic: a9: Add power domain controller node
      https://git.kernel.org/amlogic/c/c12d57bbfb3b1e15bdf31f1f7eb931251eec1e1e

These changes has been applied on the intermediate git tree [1].

The v7.5/arm64-dt branch will then be sent via a formal Pull Request to the Linux SoC maintainers
for inclusion in their intermediate git branches in order to be sent to Linus during
the next merge window, or sooner if it's a set of fixes.

In the cases of fixes, those will be merged in the current release candidate
kernel and as soon they appear on the Linux master branch they will be
backported to the previous Stable and Long-Stable kernels [2].

The intermediate git branches are merged daily in the linux-next tree [3],
people are encouraged testing these pre-release kernels and report issues on the
relevant mailing-lists.

If problems are discovered on those changes, please submit a signed-off-by revert
patch followed by a corrective changeset.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git
[2] https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git
[3] https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git

-- 
Neil


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
