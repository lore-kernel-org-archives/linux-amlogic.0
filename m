Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FACE606A31D
	for <linux-amlogic@archiver.kernel.org>; Thu, 17 Dec 2026 13:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jtMouAbx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EsRxeHqE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wlVxx6Nx05/T25tiDdLminVwd1ygowedcMOviNbHTNM=; b=jtMouAbxJHA6qXhUlRcJS5z/u9
	I9SR/QyUcAYAesdfXL+359KnILGmcMKczknLJg7DSE1Y6JlChfnuUgyN4yFgNspdJdf1biX3ALQTG
	sGRbFSLFsHXv58PVOJLHY/0eKX3g5S4BOQMY388zbyUWDladNMBsJSGrBIK8RUXaXCRCq+4CXpu1e
	/i8g66AKwgzDAlmQ7bz2gH6iM7YvXulc5C8t4daaZF5KpTCDNR21zq9W4u5w/Oam07kQNEEo/2ldn
	TIs8W79dmnvVez+l52+EIvYFmC71fGZx3sWZ2UcWKE/pTG9PMnI76T5bB6oeuLspB8EaI8ziNkwEC
	mhh4zqlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBff-0000000Gu56-17Lb;
	Thu, 17 Dec 2026 13:37:23 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBfc-0000000Gu3d-1D5z
	for linux-amlogic@lists.infradead.org;
	Thu, 17 Dec 2026 13:37:22 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4ebe34a780dso468052f8f.0
        for <linux-amlogic@lists.infradead.org>; Thu, 17 Dec 2026 05:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797514637; x=1798119437; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=puLofQCM2v/b+FCw337rimhkUID24lD+LWZm7H0YGew=;
        b=EsRxeHqExJyt6PxdRkBGbejgf2C+7P5eQzXxDbcawQvuG3LKQPB16jX5Tfmoz5T2qI
         ENH7sin5EssD6dq19qfEM6kilaMV8AGVx5hguUzOMe4H6yFm2ldt6dHu1TzNZN6M+V28
         kolMHsBxI1fLFOetoVty4rWdyPTsGMvlQLH+5s26kwKZmGJbZabc9EfpqQoHbBzfqV81
         DLuSRwY7Uiley1RUupQiojNTX37gCw1jBtFpKaCy5VuRUrCBzkaB9FVzNs1FVdwPH53e
         KzILNQ5TZpRmTfZEldcc9lAu7yxnSJ8u6HOQPZwPjDdiv0CvEwzj52innMIIuj6E5tX5
         4bCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514637; x=1798119437;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=puLofQCM2v/b+FCw337rimhkUID24lD+LWZm7H0YGew=;
        b=InMVJByj9TsJR+WtUn5IBk7pOXC6ibDGYvo/rtn3uAvDM3+ZzHiAOJU2e97AqVtrmz
         KL5oqqKv+wdqAgxJTLiI64nqzaY3pxzjERLlfc/qppB8jnz6kipmaU27aIko5kSNG3+N
         YqxYBxLKr8zl03itBUjv2rwtuYb0flGTJ8muLrFsm2Gc0cWU61d8PiVEi9gDzW44tkKM
         dXqTF/g11+GiWE3qO0QTAJA02tP6i9wg+2u5PYW7+MZKBDAqWkZLRxCxTSlFbTV7/uzB
         H0vR/kQvX4xW79/rjzB0BX3iUkIV7IPJ4XHGs2y/SbDj+i7h65jLSJLyOECp+qCRA/1O
         OTfg==
X-Forwarded-Encrypted: i=1; AL+hErEF6Iy9KPQM4X90Z2PDBFCOAVUF1VR9XChLfxNJjk1fEqcejCrrf4+HYgAdR/9soz6ms1tmCsmc2m2dDHNp@lists.infradead.org
X-Gm-Message-State: AB4q+uHgUPKWVMLfoxaAaqtHKMF5EMt8YArbDsX5imOoXkakazF1ffj2
	UnlQRKFKtgwPp1Ba656nSSMTJpHVIWZIcNXLBWKMpYc6jjpKeLO8otDDHY6rcATe+uBVq/vVBmi
	3KmvID4U=
X-Gm-Gg: AZFdTZc6z90nkvMkXgwRmljJ/ci8s2ScXSkmVXetV9MzMxdoUZdjkvjgRa/+VATLj+L
	IAEzv2ffNSlAs78/wswGq/3miU+WW57GDG5ddcK4nGBhHvWCPU7/C9ugxwtO6Bg03zCwvz2FHkv
	F3aLWiIlBnOCv8N7eLD65o72dTsZ7M7r19HPcWMRX3Dmvn8ZvaNeujz6zBV2PYemy56JtznhcZ4
	Zwj3tzbnxMtGS1HrRadhDjv0A6tLLZijN4trOdVQhW12jnIm8zZWdorqVyTXuDdoCp6Q1z2Obh9
	L2022peuclmH8zRCsIu6d+joh2FjcVKGjpjaxuOh8EcWXJjVN2k1p3TLSPDDhbWXzUoewRvYprc
	ahw1H2bZo7IWJkeejLZ8yIoAumRsKFKvpFhUp/wdGht69jnM4jOP6koYwAMDm93zR++Sz07JgV1
	WyJkZWCHFI7tqYLEYDCZY4MEDVp3DViw7cpyRrSmUO3ULeoE2+YGQHMnybhXlCzdGZed+AgBHZV
	YXCMx8vbIpx8Iv5SGhdA2o93F0kLvD4+CmAIW0c8gXsc/QvLYobewci2/P5IUA+6KexBoItVYqW
	CVVT8x4CpyI1M8Jl6aX34bUwSJue82SUW2gNnvvfK/HnrCCKTN1N
X-Received: by 2002:a5d:6f0d:0:b0:4ec:4dad:e43a with SMTP id ffacd0b85a97d-4ec4dade5ebmr2820883f8f.49.1797514636523;
        Thu, 17 Dec 2026 05:37:16 -0800 (PST)
Received: from [192.168.3.100] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ab0csm13584455f8f.7.2026.12.17.05.37.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:37:16 -0800 (PST)
Message-ID: <29601a3a-487c-4239-bc2b-9cc707a7c9ab@baylibre.com>
Date: Thu, 17 Dec 2026 14:37:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ASoC: meson: audin-fifo: use regmap on trigger to prevent
 sleeping
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, linux-amlogic@lists.infradead.org,
 neil.armstrong@linaro.org
References: <20261217-audin-use-regmap-v1-1-42ea7493f57a@baylibre.com>
 <sashiko-outbox-274941@kernel.org>
Content-Language: en-US
From: Valerio Setti <vsetti@baylibre.com>
In-Reply-To: <sashiko-outbox-274941@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_053720_346544_9A51DED2 
X-CRM114-Status: GOOD (  13.95  )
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
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 10:55 AM, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Does snd_soc_component_update_bits() actually acquire component->io_mutex
> here?
> 
> In sound/soc/soc-component.c, snd_soc_component_update_bits() only takes
> io_mutex in the non-regmap fallback snd_soc_component_update_bits_legacy():
> 
> sound/soc/soc-component.c:snd_soc_component_update_bits() {
>      ...
> 	if (component->regmap)
> 		ret = regmap_update_bits_check(component->regmap, reg, mask,
> 					       val, &change);
> 	else
> 		ret = snd_soc_component_update_bits_legacy(component, reg,
> 							   mask, val, &change);
>      ...
> }
> 
> Since audin_probe() always initializes an MMIO regmap via
> devm_regmap_init_mmio() and audin_component has no .read or .write
> callbacks, snd_soc_component_register() always populates component->regmap
> (which uses a spinlock via fast_io).

That's a valid point indeed. However, as far as I can tell, there is 
currently an asymmetry in how 'snd_soc_component_' functions manage the 
'io_mutex': 'read()'/'write()' take the 'io_mutex' also when calling 
regmap APIs, whereas 'update_bits()' only take the mutex on the legacy 
path.
There are likely good reasons for this that I ignore, but since we don't 
know if in the future 'update_bits()' will be aligned to 
'read()'/'write()' or viceversa, isn't it safer to keep the proposed fix 
anyway?

> 
> Commit c8874647313b ("ASoC: meson: add AUDIN driver") therefore does not
> sleep in atomic context in audin_fifo_dai_trigger(), so both the new inline
> comment and the Fixes: tag are inaccurate and could trigger an unnecessary
> stable backport.
As far as I can tell this shouldn't cause unnecessary backports because 
the AUDIN driver has never reached an official release. So far it's only 
in the 'for-7.5' branch.

> 
> The only behavioral change here is propagating regmap_update_bits() errors
> via snd_soc_ret(), which is not mentioned in the commit message.  If
> switching to regmap_update_bits() is still wanted for explicitness or error
> checking, the commit message and comment should reflect that and the Fixes:
> tag should be dropped.
> 

-- 
Valerio


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
