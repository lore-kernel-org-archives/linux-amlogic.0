Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E9C0606A327
	for <linux-amlogic@archiver.kernel.org>; Mon, 30 Nov 2026 08:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NPlhlOsR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PZ2j286O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SdEA9SyXiGSxNxcqHOdERF7rAtZRfGDmANUPtki9M7o=; b=NPlhlOsREX76yeh5XGREh7da6B
	yaO699ztFFfsT795ON7WYDLTNyFSK0gTBgH7f3BSNlRJcTALT53Xl9z3JdY4Ffv1rDG0lJeBZ4iTX
	4O8kdi4C3HT5+IeIdjmONBH9VIkrLOJp0Yc9uQ0ezzZPCJDng+p6V51sEE08y30gcJt7VMJS13TpQ
	j9rrLYhEOglfDthmuoZJDBPwl7k+V2r/5l5GsoF8m+rLEMY2E3phORzgyjr8OYbkiJyMw2E+Membz
	Dna9a2EHxeayORQApchcqMCjYODqScarSBaopJHZCfF6unse903fC/SMrV51Nh569afNGNTlbpbrw
	8lUkdilg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwtF-00000003mlQ-37x3;
	Mon, 30 Nov 2026 08:37:37 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwtB-00000003mhz-2v4P
	for linux-amlogic@lists.infradead.org;
	Mon, 30 Nov 2026 08:37:36 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so9233913f8f.0
        for <linux-amlogic@lists.infradead.org>; Mon, 30 Nov 2026 00:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796027852; x=1796632652; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8AfME3LerhvpOt4sE/DaTr0GVXFxuc95+31Jkti7CbY=;
        b=PZ2j286Odd1gwzndIo7TgAehJhDgdXxLz+JqFxW5GH5PrWVxi7UY0oT7NtzFwDuTXs
         4sIB8pMCYlunJkFCqaMbbe8c6y2WyBnS//7NLu/wLhda3QJmPeKfsrQSjVR6Jm6J13tl
         pp3Zy3VVgit0pg+Ks8CZFvk/nxBYVW5ufbYdDkPJGuYBX0diUlS1wlJYzlImGcR52ZoP
         yZgLoxy329e6CTaYUI4xL7pYJQnUmpwWNHiZtb76AAL2oUzZAmx9LQe/5g4SPToKVPtB
         6k01iM9kA3awy8wh9c1U1h2ldgD+vxq11WsB3FQ9dUx3odxo8zKWSq6sQ9LSaNPcPLkH
         2D1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027852; x=1796632652;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8AfME3LerhvpOt4sE/DaTr0GVXFxuc95+31Jkti7CbY=;
        b=AYbjNhRA6iwcSm/8Ztw7G3ezkWBIqqQ2+WGg+Ir1b2YwdXwiODhXnX3i90qHLIXyxG
         l+5L3j9q6bCsy0JMPwlBnVu9EWEcvNGObQnVkyRLL65PffXNdshmsYVclLJdiiF7+CHL
         0JUtrHbGtf5gAo24Nb8o9DDVkdOurHj2YFfL59f/lzYc8yArmVd/aPFEw/hAvi4mjNEt
         GWLXDc3P0lVuHRc7czyeaYSsbaC5HH19H5gVM3Fbpmhh+dJtTVrLhK4ej3ZbmuD48b++
         zfQ7qvfSYhuDLtBr8aYCLpzWzOM44ygZm10c8Zs/YxExHgBqGPlwOge1TKWFXv/CvV6v
         8plA==
X-Forwarded-Encrypted: i=1; AL+hErEfTJCHDDxtdnTsScsfC6vlNAxcDPpp08N2203Ua7ASuKUC3ZvKF1lHMGHcTZMghiVach7mwgBwEBaNKg6U@lists.infradead.org
X-Gm-Message-State: APuU4Z889ztr6FUjpP3zchbZ2cv7YQrXxnASGrd354w4bIiiIrmDoAAo
	4Dxh7JTUlSRzvkWv0znuU/VbSXnf2gfKizIgv6pLFL1T2bN/4cUEQIlmoI8sIWcD4Fo=
X-Gm-Gg: AZFdTZcUWMK/rbzTRUcgyOCHOrpmnskY51bfgzTfXoyv8OINv539V0EIqprj7yWFGM8
	8k0ajpI/Z8rYAS/8s40BnAsTAKygDo4Y+eFev8bNkxecH3kBaUbqNZsQbtYvns1hU2EYChwJcJb
	PgByVLbUcremOM+qwo7YN/+0lbmmwoDme5sYBMM2/WNrjxuUI2lyuAxGgKk0orKyvKvf+opAc3I
	1tHWH0AtWZRhzKACLpFGli7BTSLPqlpF8+45+8mXT1Rx+DFW15lIQYISVSGwbmeqUQQWr0yA+Tt
	9g/aSbnVqwWVedsKcZyrHUomDilgEzuCGmnkWP+MroR769g7TjG7CNMKoVa832ezxvx1oFwDZcm
	5SascjVe1387CgqmYZBCGIGX4kja2C0TB0Sg/cXfIJH89muB61PwSYvyWf4tUojw160LjNMr00S
	Y/NfxNolKcC0XlvZ2D6EzYDEvAL4kRjzMbJlrxcx3WcHoX23VvhbN10DU4sn0rzTSTa35vEvLiJ
	40S2CGv2iCTwRaHkRYM3kKqomn55AUYBlOKnV0TQVvhdB24W9UnwgLNxPZv2VzkCrtUBEqcz5Tr
	dkRx+toargh/SIdWgbZ9uKR36BSMu24CzedjM5nT955y15znww==
X-Received: by 2002:a05:600c:64c9:b0:4bb:679a:86ee with SMTP id 5b1f17b1804b1-4bb88938dbemr643353085e9.29.1796027851660;
        Mon, 30 Nov 2026 00:37:31 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm752977225e9.0.2026.11.30.00.37.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:37:31 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261123-fix-a4-pinctl-node-v1-1-c92b931a1766@amlogic.com>
References: <20261123-fix-a4-pinctl-node-v1-1-c92b931a1766@amlogic.com>
Subject: Re: [PATCH RESEND] arm64: dts: amlogic: a4: fix pinctrl node
Message-Id: <179602785105.1116420.7950218215010422992.b4-ty@b4>
Date: Mon, 30 Nov 2026 09:37:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_003733_761841_EEE51BC3 
X-CRM114-Status: UNSURE (   8.83  )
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

On Mon, 23 Nov 2026 08:24:53 +0000, Xianwei Zhao wrote:
> Fix incorrect pinctrl device reference when adding GPIO to pinctrl device.

Thanks, Applied to https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git (v7.5/arm64-dt)

[1/1] arm64: dts: amlogic: a4: fix pinctrl node
      https://git.kernel.org/amlogic/c/07b8e17a918f477b7c0bfead5a34ad84352c6608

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
