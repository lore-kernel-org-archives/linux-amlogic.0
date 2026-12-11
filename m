Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16913606A682
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 16:06:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ba9BkDKR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VbKWZZY/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AuxXQi3J2k44IdUbPngMujYpU2a8IHe0EjDcJt2i+g4=; b=Ba9BkDKRfSxpP66uNy6I+2AwuL
	Gn9yIltO+L/FWpVOo6V2XKeN+ZrFqNF8Hw8R1CS9t+RdVI2ElYkybEdIt6Nmh1PdE7UTEFxXEJZuV
	OyC547RLjTGE1ohf+BoygaoYO89wgS9jYXjGdl0PtxWBy71LvzSBYKeRjDp7TdOFOTtb65JtI39IC
	k+rfb+cRtOLc6jIAgYIjUnAoUl8NCw8883JKcdWYIzl08jiVLnMRrp1G2mUJillZebMyzfedw5f1P
	WLUXTJfUgG9UkKMvGDuG55s1Aw3d3ukWkMluzDx2NG3/L+q9roOFRlnl1MxArFA5qJLMEIAdk5uVY
	GHk/JK5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc38Z-00000001Ftu-3Jtq;
	Fri, 11 Dec 2026 16:06:23 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc38X-00000001FsP-2BCO
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 16:06:22 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bc20334795so10212015e9.3
        for <linux-amlogic@lists.infradead.org>; Fri, 11 Dec 2026 08:06:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797005180; x=1797609980; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ISmS+oHKcFb+PXrwcy6BxnDaRfzuK4fRSvq99SPWs3M=;
        b=VbKWZZY/B10TPrP2nBuEQKHuRWYStjFprpI/TMBx8TteTjz1xec9CDs56pJC6XqxK7
         uiGnKMf5yqxpfz+YBSrr59XX42LWwZzugkWMvq/pfe0bfPWVWgZB+LNNZ5eJZV33hDs5
         BeJHpcPtclOZ8Sy4i+pyEUZpCqTLNs0lMrFmaCOF9nJtvUb0QaTA2zxMFd8eHf/q2dFI
         kfEhEJf8jVb9Dl58cDl7jH39LHuR3MKmECkJB2FkwuNpRpojFPQ2P5F4uDG6tvYG25LV
         fUtXccAKks5bTxAmMRtTAr81XnMtCbYVRJ/TUAVGbpRyLIAY53Jtw8qPZkrQb/+/r0Q+
         gBCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005180; x=1797609980;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ISmS+oHKcFb+PXrwcy6BxnDaRfzuK4fRSvq99SPWs3M=;
        b=MP2dwChlhKIhI5iuiT+JM+PGPX8v1ePj/C7FTgLABmGsb6DFTYXcmQXzu5Y5JgPbT0
         RotrPU6KfsgT3pNmUaclyXVsH+KQJ121CLuVonHhQAXncRZH7at+2SM8/Nfltx/I3sl7
         VwkBw0RsTLjoI5tBRytLK65NGsfrGyRBnPyytqwlQhNLp5QIhXH6rWfrlbr7i0GfXTIZ
         DJZKKAEFO60yyGxYcyddLYP72Tq1hdi7dQclDS2nNI/XRtGTBO34ZeMl1XThued8+oP6
         AuOWeeKMNEP7ABAR2aJ67lpmT3w84TX98bv6Jmg/9EU09k3+kwT/Rby3qMfeL7Fv2Esz
         uZxA==
X-Forwarded-Encrypted: i=1; AL+hErHlWW7A+Kw11JuvhQKIubqhc1QfpMdSIc6h2ja2zb2pbKUh5+Uzh7Tj87IczCpzvCQC8z+4Q68w4cO+AgHS@lists.infradead.org
X-Gm-Message-State: APuU4Z8q8/RT4lh6D46nKJG/h3u8fTE+ZvIxM6EjnweNNODxbFj2WwTz
	ZVzLcF5rGwwB5NP4JXUeF4B7k0s35bL2REjMdS8e35oUYJhAZPjKcE+Mx3tGz4kIFTo=
X-Gm-Gg: AZFdTZek49QnJ89F8YUb8lKpRf4zdAyaHsYEZra3Jt26sDCRGmggU43Le3dPBhgPYht
	kZNFEknhfPGFfrmzpxvsBOmbSpfsmtZBk15X3vHLOhgQY1WsyxebE5OnLlHhH5ybd8rY7NcdF3Y
	hn65JtUqvxom9Cs++uL52y72JfQa5LFR2VZIyB+tfja1h0iYh4ddLn2t5z4wxykNv4AwddELxjj
	DkwhvidxNy5YQmYncp//LztSO6JnZv7NDYcW8nyKbizUXuCkEs6wlBqWCJq+H5AXwubZrw1DHyc
	aXZFRk7Atyz2PJQxdpE4EQ6+t9QbTcMc3DYpUAtsW3Vb0dZFtT1g5c/cj3svro2ooa0ykM9HyMh
	47p62CDxvHnzAhdjxYwW2hqT+Ih03f875KwOfxkvVRRn1Mz8aNiohLpClj9KXek70wmJ3Si3IlS
	r99xovpA/Yppo2UxHRxNtdYX6mtno0NN5ACsmCciNzHeG4DOxDy2d2i1sxJ7Ne9gr1+cnCUvHlh
	3OGzH2MFmM/JaEDMmADFu3SJoC3nflViRkfVDGTXRrdr0O9nbVTvP3VT9uNGCBVFuJUYA3aUyEO
	X7M0zLbOXmWiFnZ3r8GPgrtqhGefTryHQue5r1/+M9bixtEn
X-Received: by 2002:a05:600c:354b:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bc27b8eb0dmr61367615e9.27.1797005179746;
        Fri, 11 Dec 2026 08:06:19 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3423487d0sm6050075f8f.34.2026.12.11.08.06.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:06:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH RFT v4 01/14] clk: divider: Fix a division by zero in
 divider_ro_determine_rate()
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261210-meson_refactor_n-v4-1-c9c808b4a7ad@amlogic.com>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-1-c9c808b4a7ad@amlogic.com>
Date: Fri, 11 Dec 2026 17:06:16 +0100
Message-Id: <179700517684.4130260.7472757098928653334.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1030; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=gFywbyQhtvFcKxc3BGQ7HSOAp6kWq8bOUqXJTCN/F4k=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNky8lV8XlfeFG3ev9VJ/sVE941/PzRNmtavv7b9yWW+T
 h2ODKPujlIWBjEuBlkxRZYa7mrxd5JaX2ZN17kNM4eVCWQIAxenAExkLxfDP5vQVatZnO7Oevbh
 e3/kiiy2MPtHr34s4LHIPbS+zNduWiTDf/8khwXNn9a/X8NdfO3B7NcSkxI9etTZxWwk9sV1XZu
 fxAEA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_080621_577885_4C0E874E 
X-CRM114-Status: GOOD (  12.27  )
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> divider_ro_determine_rate() decodes the divisor from the register with
> _get_div() and then uses it as a divisor. Nothing guarantees that the
> decoded value is not zero: a divider table may not describe the value read
> from the register, and CLK_DIVIDER_ONE_BASED encodes a register value of
> zero as a divisor of zero.
> 
> With CLK_SET_RATE_PARENT this asks the parent to round a rate of zero,
> without it DIV_ROUND_UP_ULL() is called with a zero divisor, which is
> undefined and divides by zero.
> 
> Treat a zero divisor as a bypass when CLK_DIVIDER_ALLOW_ZERO is set and
> fall back to a divisor of one with a warning when the clock does not set it.
> 
> Since _get_div() now handles CLK_DIVIDER_ALLOW_ZERO, the condition of the
> WARN in divider_recalc_rate() is always true; simplify it while at it.
> 
> Fixes: b15ee490e163 ("clk: divider: read-only divider can propagate rate change")

actually it should be

Fixes: e6d5e7d90be9 ("clk-divider: Fix READ_ONLY when divider > 1")

-- 
Jerome


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
