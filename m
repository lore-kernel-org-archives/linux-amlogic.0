Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6859B606A31A
	for <linux-amlogic@archiver.kernel.org>; Thu, 24 Dec 2026 14:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=5DJXoXNO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UG6A01//
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dJk5v+7qsKytPpEXJVyfFsBd0S9gGo81Wf6O1dYwbZY=; b=5DJXoXNO3GhOL230+wkyjcbcc5
	T9S9F5QnYI8rLqnnz9W/UabUhBVRGnHkgA7Xb/YYtWQTnhT6juS0SeVnv28gfVF++lQx8ZXn/ZcNu
	6w23TI8L/3xlhvOlm4/qyIvntKHNou6BxCdein87y8jiLzeVYRwl8oL8ehIQDxv8cxkHKxuwLV+Mq
	cqSp8vjPze14Hd1urqQdLSQQxD6XMeSPhI7JTsKdTuYXo09kQUHv+Y6v2BkQhmFAU91MDBxecKjCr
	2CzW7gZsazmm3LSfTP9iw3h0117Ud9fnSbkfqWcF8r9hQAEL1JO54vGlbDQurODczlIxWJ/L9lnqW
	G3W4x0QQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjMj-0000000FFCV-1HF0;
	Thu, 24 Dec 2026 14:00:21 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjMg-0000000FFAS-0xBA
	for linux-amlogic@lists.infradead.org;
	Thu, 24 Dec 2026 14:00:19 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id AB5761A1668;
	Thu, 24 Dec 2026 14:00:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7E481604ED;
	Thu, 24 Dec 2026 14:00:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8FCC9102F1ED1;
	Thu, 24 Dec 2026 15:00:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798120814; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=z7Pbr1vmqfsSBG190LSpgE4dlVX/j/5wwNeGuhxHP6w=;
	b=UG6A01//wtakrtAVkjbyeAH/5hV3BhL/7Ke2s8SA3pm/4JIutkHHsYxYSQwjwvxfJVORhs
	Ll+mdioisoLHnOQjdSsJOlgllIUtAiZYJOK5ntciJO8RtrQkx25BFTuI3JwY6UyLpISvT+
	dlYrLMNmWOYtyH+1nKLmyrXt4MCsYiC/6AlBK1GVp1OSrfzkzNxe12LMKlX0j8Pjor13nT
	cC0iI/0DeRZ8vGkICaHxdQ9mx/UF69BTGNgPZSQSQdugdrxYp7uiZ77HcVlY0/2ibSGRtZ
	5ny9pxGBBCHx3wpZvR1WcA1TNtVRZR1hSyl3IM7NldU404dxQpLOdLD8FJNlug==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>,  Brian Masney <bmasney+clk@redhat.com>,
  Jerome Brunet <jbrunet+clk@baylibre.com>,  James Hogan
 <jhogan@kernel.org>,  Mike Turquette <mturquette@linaro.org>,  Michael
 Turquette <mturquette@baylibre.com>,  Krzysztof Kozlowski
 <krzk@kernel.org>,  Marek Szyprowski <m.szyprowski@samsung.com>,  Ulf
 Hansson <ulfh@kernel.org>,  Sergio Paracuellos
 <sergio.paracuellos@gmail.com>,  Heiko Stuebner <heiko@sntech.de>,  Neil
 Armstrong <neil.armstrong@linaro.org>,  Kevin Hilman
 <khilman@baylibre.com>,  Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>,  Jonathan Corbet <corbet@lwn.net>,
  Shuah Khan <skhan@linuxfoundation.org>,  Randy Dunlap
 <rdunlap@infradead.org>,  Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
  linux-clk@vger.kernel.org,  linux-kernel@vger.kernel.org,  Stephen Boyd
 <sboyd@codeaurora.org>,  linux-arm-kernel@lists.infradead.org,
  linux-rockchip@lists.infradead.org,  linux-amlogic@lists.infradead.org,
  linux-doc@vger.kernel.org
Subject: Re: [PATCH 5/9] clk: move the protection a clock carries when it is
 reparented
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-5-3c515a04a7f4@baylibre.com>
	(Jerome Brunet's message of "Fri, 18 Dec 2026 20:05:11 +0100")
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
	<20261218-clk-ccf-range-fixups-v1-5-3c515a04a7f4@baylibre.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 24 Dec 2026 15:00:06 +0100
Message-ID: <87h5g24w49.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_060018_427337_227A01A3 
X-CRM114-Status: GOOD (  18.87  )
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 18/12/2026 at 20:05:11 +01, Jerome Brunet <jbrunet@baylibre.com> wrote:

> The protection of a clock also applies to all the clocks above it.
> clk_hw_reparent() and orphan adoption can move a protected clock. When
> this occurs, the protection stays on the old parents and the new parents
> do not get it:
>
> - The new parent can change its rate while the clock is protected.
> - The old parents stay locked.
> - When the clock releases the protection, the framework gives the
>   warning "already unprotected" for the new parent, or removes a
>   protection that another clock has on it.
>
> clk_set_parent() and clk_set_rate() do not move a protected clock.
>
> Move the protection in clk_reparent(): take it on the new parent and
> release it on the old parent.
>
> Fixes: e55a839a7a1c ("clk: add clock protection mechanism to clk core")
> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
> ---
>  drivers/clk/clk.c      |  6 ++++++
>  drivers/clk/clk_test.c | 58 ++++++++++++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 64 insertions(+)
>
> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index 816a1d4dac6f..e33f99c29f9b 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c
> @@ -2140,6 +2140,12 @@ static void clk_reparent(struct clk_core *core, struct clk_core *new_parent)
>  {
>  	bool was_orphan = core->orphan;
>  
> +	/* The protection on the clock moves with it to the new parent */
> +	if (clk_core_rate_is_protected(core)) {
> +		clk_core_rate_protect(new_parent);
> +		clk_core_rate_unprotect(core->parent);
> +	}
> +

That was clearly missing :)

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
