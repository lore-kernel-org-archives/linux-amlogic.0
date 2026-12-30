Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9806606A31F
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 19:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=anX6UFRL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XAg36Jlc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mbpPByJAvVxtU3qtePCMQ22GXFBviT/c8qaoOXZZzbU=; b=anX6UFRLFXuMGOHcCaJqzx6Xyf
	IBQy/em0fAi74hc4uzjykdzTJeRxZCbbKcAdfYF8Nw+rg8h5j3h+ktZsBQguNcGM3lS+ouFJt25Pw
	VQJKsYZC9ltGFMCbJi+PFMiMiI3WrZEGzZtpPJYNcGiDYQ0ousAwDi1OLzQziO3W3xyXEu6jJub0s
	cOwpcWO0ofBHI6KUauWPpD0+uq9F45T2c1jlqdQyeEbnkfMMMvHsSdMtF2SpFAo2nopqPZaRPkBUh
	jRMJd7pPD74WJCqgXukh7gNNQ2TKdIcsK5RZWWWkwnNXF0pZ/5S9ibIHpfnseepUj+L9AALn15wu9
	bUowtFYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizJa-00000006HYV-1kzv;
	Wed, 30 Dec 2026 19:26:26 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizJX-00000006HXH-1J3x
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 19:26:25 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4efdb556955so3938358f8f.3
        for <linux-amlogic@lists.infradead.org>; Wed, 30 Dec 2026 11:26:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798658781; x=1799263581; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a3RxBsPV5hfxUB8FCAJ0d8/EVolL6RzEULNzwbbDua8=;
        b=XAg36JlciaAyaB32c0el9A9TWBO7ozdhjZWMukYfMxfzFtkOBzYUyyFBWZSbECCL5H
         +ojaIkPUnqYPmgKQL+qU2X6LKvjvIRRXU/1QSu0raF7jCztNQ9HH/o+oBcRVG1blczGg
         Tcd0V3x9JrW6Rp1BuQBFP0Cr7Qmp+Q09VtIo+JhPX250x9mEBOj39HYrMYJjU/WNGgOy
         FXFVkbTqgySDjDIey1e/nYXWXf/tVAu9TrubRhoAIeHo8lZavh9+kvcO9PVBE28znKYi
         lzQ3Z3JXC21Q6gqd43YjPrF5OGN0LjyUx6gxQwL3GndfLMRlDYNRmIfO/QlmDbsdQ17/
         YGBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798658781; x=1799263581;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a3RxBsPV5hfxUB8FCAJ0d8/EVolL6RzEULNzwbbDua8=;
        b=yZb42JFaWwcWioQym7LR5DKh6qzuTm8+vPAF4t6wK2s9Ik2AmDYOZwHsSyNURfCSSx
         KLSziDNzlhuAmA0nwvOUI02EcfXuYzx3wN8Ulf3jRMtH4g/7+oPDSUBpHq2MJqjpf7aB
         Hj5e4LX16K2UyLs7vzzL3ihx87DXdObU3EAd/owqt2DXZOhp126Kyrw9DRlTdaNH1JcE
         1YCM6MuII0TnI7H2leVFskI4S0f0CUyb92L7WzfNhN7Shtl1TcttFSZiTf0YuCcdZtxS
         mgztY8FCSO+wVWEtt1hGV2RV0w2UoqwgA7v0FuRuVwZWbMuE8UBh0upbEmtKS8UN2cGq
         S0tg==
X-Forwarded-Encrypted: i=1; AL+hErGvuxt/9PeWj56i9TDKHaZ9Rt/NvAJ+AJWXZxXZacGk2ezmTUU/65E2bbiXVmv4bTZFfXgh8aFvsyAVbcPj@lists.infradead.org
X-Gm-Message-State: AB4q+uExLzuJDG98vjx2iQBGGxlrGRQTmXq/0vUUqPLpUaWtmTi/l/mu
	ib5Swb8Pa3KxGPiJH8xiZoiWkeJ57CFQ190BAQoYpiGwK6VZybCvJqhhmoq1nQwmsLo=
X-Gm-Gg: AZFdTZfZXzLbw4H/6S/PWZIKs99qOuzWbcTUkRrfMhu9OUi9XLM99u3PeYmGTNrZGLD
	+1BIQEuN5iRcv6gGVNq5lEkQ6uEpxDqiVG/p6M5/Z8zfKj+h9odmT2KfgLSIDBVNCOLQlutCgvn
	+zhixcnPSgB8CWhDXUUJXtKJeIYrT1hTVPMeGA78p4Gfn+aFtt8/ksm91/k8ROBp5ugZ3JQ1y9t
	StkdFiw7QDvReXA7bzxxnrqYU+YVWqM8IESLXKoP8t4JY3MUnwyY8WcaZeIMt73DdOH/FMlVisI
	n5d86wO+d+PMrvERIy9TwQOv5AvPU7gfLpBLfGI9Vcfr6kBC+rZfEDbR4ORx3ejl0Gf940kHIiW
	wFQi4R6Sw5U28PGfWyYTHom4a6ZlL86V3eKGbN4K6hfVRJi8LLNNKyp6bmD4tXqz7cWa2E6pIXH
	cQm5E9FvjcidPiGLGVdcPvLTS2F6g7b5UEfzuKJk270VS2MJdmIqe8NkSxlO8JsLRB/SU/LVsZJ
	MWjFKN68ipeaEz7tVaJiDqCiQfEt81/vN+OFiMj3IJolOgKl/7MstL+FfE63bokZrj9mkAWXDE9
	MB7yllDY9EuHI+NcYtovP9M6EWcYAOK8MCJ/6FMmiwncy/MPVlR1kk0cW85H8OziOVRUyA==
X-Received: by 2002:a05:6000:288b:b0:4f1:6dcc:f24b with SMTP id ffacd0b85a97d-4f17151c44dmr10169602f8f.13.1798658781111;
        Wed, 30 Dec 2026 11:26:21 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1379f6f89sm50089061f8f.52.2026.12.30.11.26.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:26:20 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>,
 Mike Turquette <mturquette@linaro.org>, Michael
 Turquette <mturquette@baylibre.com>, Krzysztof Kozlowski <krzk@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf
 Hansson <ulfh@kernel.org>, Sergio Paracuellos
 <sergio.paracuellos@gmail.com>, Heiko Stuebner <heiko@sntech.de>, Neil
 Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, Stephen Boyd
 <sboyd@codeaurora.org>, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH 2/9] clk: only set req_rate when a consumer asks for a rate
In-Reply-To: <87sdzm4xag.fsf@bootlin.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-2-3c515a04a7f4@baylibre.com>
 <87sdzm4xag.fsf@bootlin.com>
Date: Wed, 30 Dec 2026 20:26:18 +0100
Message-ID: <1jecaysh7p.fsf@starbuckisacylon.baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_112623_663164_EE325C17 
X-CRM114-Status: GOOD (  25.72  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu 24 Dec 2026 at 14:34, Miquel Raynal <miquel.raynal@bootlin.com> wrote:

> Hello,
>
> On 18/12/2026 at 20:05:08 +01, Jerome Brunet <jbrunet@baylibre.com> wrote:
>
>> req_rate is the rate that a range change aims for. It must be the last
>> rate that a consumer requested. Currently, this is not always true:
>>
>> - At registration, req_rate gets the current rate of the clock. A
>>   topology change also writes the current rate to req_rate. Thus a
>>   range change can move a clock back to an old rate that no consumer
>>   requested.
>> - clk_set_rate_range() records the clamped rate as a request. When the
>>   range becomes wider again, the clock does not return to the rate that
>>   the consumer requested.
>> - clk_set_rate() returns early if the clock already runs at the
>>   requested rate. It does not record the request, and an older request
>>   stays in place.
>>
>> Record req_rate only when a consumer requests a rate: clk_set_rate(),
>> clk_set_rate_exclusive() and debugfs. A value of zero means that there
>> is no request. In this case, a range change aims for the current rate.
>>
>> A topology change now drops the request of the clocks that it moves.
>> This replaces the fix-up done at orphan adoption.
>
>  Nice.
>
>> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
>> ---
>>  drivers/clk/clk.c      | 55 +++++++++++++++---------------
>>  drivers/clk/clk_test.c | 90 ++++++++++++++++++++++++++++++++++++++++++++++++++
>>  2 files changed, 117 insertions(+), 28 deletions(-)
>>
>> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
>> index 4feffd45244c..c8ab47762194 100644
>> --- a/drivers/clk/clk.c
>> +++ b/drivers/clk/clk.c
>> @@ -79,9 +79,9 @@ struct clk_parent_map {
>>   * @num_parents:       Number of possible parents.
>>   * @new_parent_index:  Index of the new parent during parent change operations.
>>   * @rate:              Current cached clock rate (Hz).
>> - * @req_rate:          The last rate requested by a call to clk_set_rate(). It's
>> - *                     initialized to clk_core->rate. It's also updated to
>> - *                     clk_core->rate every time the clock is reparented, and
>> + * @req_rate:          The last rate requested by a call to clk_set_rate(), or
>> + *                     zero when there is none. The request is dropped every
>> + *                     time the clock or one of its parents is reparented, and
>
> I don't know how precise we want to be here, but while I understand what
> you mean, I believe we do not want to reset req_rate when reparenting is
> taking place during a clk_set_rate(). Maybe we could add something like
> "(except during clk_set_rate())".
>

I have clarified the description in v2. Thanks.

> Regardless of this, it's a good step forward.
>
> Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>

I have split this change and slightly tweaked consumer recording
when the clock is protected. I did not keep your trailer, just
in case I've made a mistake with those new changes.

>
> _______________________________________________
> Linux-rockchip mailing list
> Linux-rockchip@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-rockchip

-- 
Jerome

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
