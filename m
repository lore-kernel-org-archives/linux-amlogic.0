Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF64606A31A
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 01:02:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R7J88RoP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jzhU8Yhh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3puMJe/fjL8ChTctD+rT8Fe9G3sF4jBauxQnoR1CbSU=; b=R7J88RoPZsE5IVkq7aCb5mz+Ie
	hJS5armzu0c73Lyx9I89SKlj9O+Nk8dL0G3Rb3XKfjB+eeT3pavdNleD4CH6FQY+4TJIbevDtFd3y
	n00CexkvP5rVdVozo7Vd5vOzfrv2uvFbL7NLXhfcOtMmthb14ryN06AP8ldXHE3cDu6rAHRpdZftg
	5ekY8R9WIWNlNj8hLzMrzh7PBLXk4eKIAOVOK58O8goO4LNNwLGY1grqTY/xdFOyh/jsgcxjnUX4s
	KyvCZXfOAES9vx4VhVX6UTlPHNi1S98bjRSGymOpuOSbscrWUb8FlUoJOYwdaQJ4H9J0Spvapnk8B
	w/u3pp+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp1i-0000000GxKN-3ovd;
	Fri, 11 Dec 2026 01:02:22 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp1h-0000000GxKF-2k8Z
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 01:02:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1077B40DFE;
	Fri, 11 Dec 2026 01:02:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48D5C1F0092B;
	Fri, 11 Dec 2026 01:02:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796950940;
	bh=EyuEUV8DJf9tLxrdHI6DKSpU0LwXOV2HO485IPpEums=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jzhU8YhhHlIft9FzBgeV5Gv1rPjEt90JxSPGJG1brwUzEIzFvlQuy3RVsOiggf7yD
	 soDleXvMZ9ObbMCzfyveU6Ltd18DgCMDxbjE5yO8j6DE75UcB7zLWg+NLem5vX4iT6
	 6RdFd8g6wVPk/XCYwCsnqtHHcglI5aqFJnazlm6j5EFbFmVmTMRcc6YxBKUW1DSSzM
	 uiVmQ2uWuni/FHkAoFdkuaNmeUpO6aSpfLIsNSh7BYvpRKYLbpLTiFK7bbvAbHKMUd
	 SvuL9VIaSKps+RdwKV1cvl6SYnzmC8iC9/lzwmEnDDDuedCUl/ghesn0Mv5gRJxHtt
	 kCfbzl175Bagg==
Date: Fri, 11 Dec 2026 02:02:17 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: Junyi Zhao <junyi.zhao@amlogic.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Xianwei Zhao <xianwei.zhaol@amlogic.com>, Junyi Zhao <junyi.zhaol@amlogic.com>, 
	Markus Elfring <Markus.Elfring@web.de>, linux-i2c@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v13 2/2] i2c: amlogic: Add Amlogic A9 I2C controller
 driver
Message-ID: <axtGamIxXCnKNNR-@zenone.zhora.eu>
References: <20261126-a9-i2c-v13-0-926e2072cc4f@amlogic.com>
 <20261126-a9-i2c-v13-2-926e2072cc4f@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261126-a9-i2c-v13-2-926e2072cc4f@amlogic.com>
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

Hi Junyi,

...

> +static int aml_i2c_xfer_msg(struct aml_i2c *i2c, struct i2c_msg *msg, bool last)
> +{
> +	unsigned long time_left;
> +
> +	i2c->msg = msg;
> +	i2c->pos = 0;
> +	i2c->error = 0;
> +
> +	scoped_guard(spinlock_irqsave, &i2c->lock) {
> +		i2c->state = (msg->flags & I2C_M_RD) ? A9_STATE_READ : A9_STATE_WRITE;
> +		aml_i2c_prepare_xfer(i2c, A9_FIFO_FILL_FULL);
> +		reinit_completion(&i2c->done);
> +
> +		aml_i2c_set_mask(i2c, REG_CFG_BUS, BUS_NO_STOP, (last ? 0 : BUS_NO_STOP));
> +
> +		/* Start the transfer */
> +		aml_i2c_do_start(i2c, msg);
> +	}
> +
> +	time_left = msecs_to_jiffies(I2C_TIMEOUT_MS);

where is this 500ms timeout coming from? Looks a bit short to me,
if you consider a transfer of 4095 bytes might require a bit more
time. Please do the calculation properly.

> +	time_left = wait_for_completion_timeout(&i2c->done, time_left);

You can use here i2c_update_timeout().

> +	/*
> +	 * Protect access to i2c struct and registers from interrupt
> +	 * handlers triggered by a transfer terminated after the
> +	 * timeout period
> +	 */

...

> +static int aml_i2c_probe(struct platform_device *pdev)
> +{
> +	struct device_node *np = pdev->dev.of_node;
> +	struct aml_i2c *i2c;
> +	struct i2c_timings timings;
> +	int irq, ret;
> +
> +	i2c = devm_kzalloc(&pdev->dev, sizeof(struct aml_i2c), GFP_KERNEL);
> +	if (!i2c)
> +		return -ENOMEM;
> +
> +	i2c_parse_fw_timings(&pdev->dev, &timings, true);
> +	i2c->frequency = timings.bus_freq_hz;

we could check here for !i2c->frequency and either set a default
value or return EINVAL;

Andi

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
