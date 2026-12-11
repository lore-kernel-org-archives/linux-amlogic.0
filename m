Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD511606A31D
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 16:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FYgQUGwh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eAZ8JZKI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zrKhAiLQpjmLtbwpmAWQ+veZldTIelmtU29iM0a39aQ=; b=FYgQUGwh3NLitSUsBwfNld5p0U
	CekUQhiJeffkmxDp68QbLkydXjk9QEkhtZaHn1cWrPFyuNc9NfFBrLyNr/mTvNKzFn8+2/u9eLlmd
	4hAs6TCxrOHaWoAfSrbSRpUq75jNixNfFWbxEFB3FeQ66Se3RZWxg3MKC4eV1EkyKSiim25xR8I0j
	3z8WB55WmK60ur9wedc0AgDlY0cRrDeMRLnhLcahpVAE+LRDKnZkZqsbgj0kIngTsN+mqXrcdxOXw
	P6LyoQWPcyuY1lfymEPy2RQT604hsnDTGfDz2M91d1p/+cb6w/M2DntMarOIsj/Vyh57J5d6xATEW
	RYhyUc2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc38L-00000001Fqh-2ReL;
	Fri, 11 Dec 2026 16:06:09 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc38I-00000001Fpy-1cVw
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 16:06:07 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c52640e8b95so242805166b.1
        for <linux-amlogic@lists.infradead.org>; Fri, 11 Dec 2026 08:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797005164; x=1797609964; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U2tWnOgehxTlDlkoy4BDPGUFQuJJ6btb1a/9nK0OlHs=;
        b=eAZ8JZKIIEgXVlw3FMcLycTzuq3yPJTXOgTHTUMhnqoM/38lRg+SXspWaxgezf2+9x
         F1bi2H8BmxXqb+S3u/VJV6xZJwDDBfgMOqksoFLnxLPO42zLCYcFiLdpLbphS/AwiqPk
         jUhdM4mZ7lnvMlNWr4ROTNQZ6+wXb99tEAyMy/Tkx9S4nDm0RtqzPkE8te6LLeBU2x6e
         8JdN43zzvNZ6Gueq+G2FmOErTtDasTZ+hvYzATL4uM0ZVgB1mf5XxEXxIzyQ/xnXvRN2
         UKJgQ9dQdygDiOYsUEpzeeOAc+itgL/9awUo2uq20A99TW1A0k+Ze1kzuaUoRMuELhqv
         mxtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005164; x=1797609964;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U2tWnOgehxTlDlkoy4BDPGUFQuJJ6btb1a/9nK0OlHs=;
        b=JkjNfgeLi+8ArYG4dqtZxwMCs4jTEp8JxydSUYAMryTdsphAWJYG9r/XXRul/nm1RA
         eXJeaeKMB6lQlqUrv1VRlEG62rnswzfm3cCqw1WEfisLdpGGBWat8/QVWvhHdKokCjCM
         j5i8QaBwTsxc+Rgo67Brhip7xn5Wv23o9gzlTq09GuJmHW9r9G5aUNeXefqlF+q217mN
         XLkNWu1ocbIzfOkJNMjl6JCORT3ztU4AvhxB/FYfWe39j83QMkBdCdok57AKmQ/KY82D
         g1zG/xGWxFV2IncxT1LCjQ5AFZk+FLhPBRJ1tEPOYCJch1yBGGND/qkWk9s5RVmJbfrg
         DWhA==
X-Forwarded-Encrypted: i=1; AL+hErEipuVOoiL17KprdnLsGuUZ+W2BvKE16+5+N1C21TkCculLYhE6T2oCeabh+PhlRKiCysAH506Iu/UenXlq@lists.infradead.org
X-Gm-Message-State: AB4q+uFea2CyQOrNky5zQkaVFWsBI0KgTxq8hNdrT3yeujEyJonfmLwz
	Dcw0VC1OsunejXpCiLUrlwg0YZU2TsSwC7uyuWRW6U3zyYTlHnZptcDH1/pFUVIkKJQ=
X-Gm-Gg: AZFdTZcdcssD6cjGTVCLA3fPGMnw90lXmgEaZePdZrQbvATKRFRxalWLfHyZfQZ86gE
	Ye9i+Pl0E50GXnptaeMTgCEbi0a9rkVkK0fWfDaHr5yO3Mq0Cq47nEckMNuokRf6skTJNZGCokY
	ITN5MKOSwkuJikEh4oY1TDJImfhMhuyK+ETbU7CvJZgr1I6XZxcQtAcU/CldmIK3qH38J4Tb7k9
	Y8dHOlPeyOvrFX/a1xJ5Rex8ymN4X1G4fnoD8+r+ONQznZu0Ed8ZV/wSOuvExJl9MvVB4T2w1Sh
	HyNIijuIfwI2ZmZ/HmWfqGAtVc+2J2HIBnNmA26u3anwUl/L62xsZdlSJ1EFipj7rzx+89pAUOq
	9exZElahOwTinV9MpUFLVc9XsHqP6z/744VMKb18jZfic3Wi7IuMK7SCw1N9sJB900qfCngXhpv
	Uv2IX1aQ9Fu+SZ/706OtrayJrEMisAVP6fdA7w5vjDgpiQlGFSIJARL2dL/X1tIszHKqVRz6m2b
	JcemWFC6g1IvsN/ntdwwtht/ddCTQyYAdc0tlJFf0WLN6oGlEMVZ5K4dkBSLYVML+9/vH2Rhh68
	5yToEUuOQAmuzm3zdaCqGt9a192MfrYlMWSzUEbhTB0xMmVi
X-Received: by 2002:a17:907:db03:b0:c50:79a1:2a9f with SMTP id a640c23a62f3a-c55d11f18a0mr226047466b.38.1797005164253;
        Fri, 11 Dec 2026 08:06:04 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3496sm6045631f8f.18.2026.12.11.08.06.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:06:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH RFT v4 02/14] clk: divider: Add
 CLK_DIVIDER_INVALID_ZERO flag
From: Jerome Brunet <jbrunet@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: Jian Hu <jian.hu@amlogic.com>, linux-clk@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <sashiko-outbox-260948@kernel.org>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-2-c9c808b4a7ad@amlogic.com>
 <sashiko-outbox-260948@kernel.org>
Date: Fri, 11 Dec 2026 17:06:02 +0100
Message-Id: <179700516262.4130260.2312329649953194583.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2436; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=tOa3oVuwdiBkydvmVBXcp8sZarOgKSQfDb06nCFFHv8=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNky8lnOt/8orjYTz5suZFH3U3NJ8g+3ssmrP/NNdmF3v
 P9P+rh4RykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACbyW5KR4WF1RftkOZkggReG
 7BkrmyKLvl28dNn2yE3tKdNta3QsbjMyPOqeIdl1LmRfkd5RxkW1ITnvv141lX7ZYCrWt7Sh6u5
 SDgA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_080606_443066_C8F18CAA 
X-CRM114-Status: GOOD (  18.66  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-10 11:50:48+00:00, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] clk: divider: divide-by-zero in divider_get_val() on zero
>   recalc_rate
> --
> 
> commit 24f67a187b3a43bff680836b43f4d947d5b64bf8
> Author: Jian Hu <jian.hu@amlogic.com>
> 
> clk: divider: Add CLK_DIVIDER_INVALID_ZERO flag
> 
> This commit adds the CLK_DIVIDER_INVALID_ZERO flag so divider clocks where
> a zero divisor is invalid return 0 from divider_recalc_rate() and -EINVAL
> from divider_ro_determine_rate().
> 
> > diff --git a/drivers/clk/clk-divider.c b/drivers/clk/clk-divider.c
> > index 731eb00f7bede..cc9f5cc67d4d3 100644
> > --- a/drivers/clk/clk-divider.c
> > +++ b/drivers/clk/clk-divider.c
> > @@ -152,6 +152,9 @@ unsigned long divider_recalc_rate(struct clk_hw *hw, unsigned long parent_rate,
> >  
> >  	div = _get_div(table, val, flags, width);
> >  	if (!div) {
> > +		if (flags & CLK_DIVIDER_INVALID_ZERO)
> > +			return 0;
> > +
> >  		WARN(1, "%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set\n",
> >  		     clk_hw_get_name(hw));
> >  		return parent_rate;
> 
> [Severity: High]
> Can returning 0 from divider_recalc_rate() trigger a divide-by-zero in
> divider_get_val()?
> 
> When clk_set_rate() updates an ancestor while a writable divider with
> CLK_DIVIDER_INVALID_ZERO (or a writable divider beneath it) has a zero
> divisor, clk_calc_subtree() stores 0 in child->new_rate and
> clk_change_rate() then calls core->ops->set_rate() with rate == 0.
> 
> clk_divider_set_rate() passes that 0 directly to divider_get_val(), which
> does not guard against a zero rate:
> 
> drivers/clk/clk-divider.c:divider_get_val() {
>     ...
> 	div = DIV_ROUND_UP_ULL((u64)parent_rate, rate);
> 
> 	if (!_is_valid_div(table, div, flags))
> 		return -EINVAL;
>     ...
> }
> 
> On architectures that trap on integer division by zero (or with
> CONFIG_UBSAN_DIV_ZERO), this causes a kernel oops.  On arm64 without UBSAN
> trapping, div evaluates to 0 and _is_valid_div() accepts it when table is
> NULL and CLK_DIVIDER_POWER_OF_TWO is unset, corrupting the divider.
> 
> Returning -EINVAL from divider_get_val() when !rate (or !div) avoids both.

Yes I think this the proper way to deal with this. Make this a separate fix

Fixes: 9d9f78ed9af0 ("clk: basic clock hardware types")

-- 
Jerome


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
