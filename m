Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC06606A31D
	for <linux-amlogic@archiver.kernel.org>; Tue,  8 Dec 2026 16:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=itVjtzSg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=i1IkKpy1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lMOIo/LgqjTXxTN/jfXcQ5l6AHhSmZ1xVzPRnlm/Bkk=; b=itVjtzSgoIp2g9B45uwXQq+a1+
	DT6KdkhRUo8h4jObOxX+cyWTGhYHMZjWY0A/rhXnUSF2YAvfaJKXKh56Ley81geV3GxUyK91Rxu+4
	cabDJvHSCgQyZrjL9QQFIeTmBqbffoWIA1XPkLJ+suGlWr0TJLt4eyQq5VgoVqdvmWlyBsI+Dn1Py
	9cwKz4q1VU+ehxmdIvC049sIJexdlkISPqqLNxu8UWrdUz7IhIKCGFScH3ku2i6e4svLmUr9b75fm
	gh9c+2FEDNnuRSaGJ869L5TuwlkIk/j5JBwfCJ76Yvo4hAGlpmnNy2R4LIBaX79BEZ+S0Kp7iFacl
	N5xvCXOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay3W-00000009bXH-0o2V;
	Tue, 08 Dec 2026 16:28:42 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay3P-00000009bTP-3swz
	for linux-amlogic@lists.infradead.org;
	Tue, 08 Dec 2026 16:28:41 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so7844805e9.0
        for <linux-amlogic@lists.infradead.org>; Tue, 08 Dec 2026 08:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796747313; x=1797352113; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nTrvZKH/+LtLD4Etha03qe5+mq+tSYbcTHGydjMLKFE=;
        b=i1IkKpy1+/o5CjhZFuKiGXVfZjC9CcqfB9R3l2ZCG0PNHjmJMLjP3xiq8aYUGZrgn5
         FFhpzP7q3/0/Gw6EDV2Y6yDlMHWV1+be+FZgQFPc8BgAWJQPpD32sdbqwxZXIqzMRhsl
         ihtuu8Aj0tmyxVFmrfZTskv7hUsRTyEr7TG+M4Fn1fgXr00N6PLWEGiFWHAzKoG8S6T1
         PiJpP5yU6W9BR9zh2CejBp5lI6Tp3jTdQ3Bkx2UEq1GDoOQUyLI+LFD/5RN3qAQ7DhVB
         XYqHX7lpm4/seHWDS+BcIf8RptzZz9m3CqUpo/B7dC4Nc7+LspQVPW3b0cFvq2ML/TNR
         IJ/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747313; x=1797352113;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nTrvZKH/+LtLD4Etha03qe5+mq+tSYbcTHGydjMLKFE=;
        b=2HkhQO2OWkseU6b3dzl4b1SeMmutByZNQhQV0VJYGFU6IeRYCjYdOUAY2EldbRbxTV
         YSrxoS9VpI7SF693XZj+j8TyGouMRAF398qTu/FtDAB00d0qqxDJPxP20cO4+PbXc+oJ
         AqCpD8rMCcDXMlyYzEkhOH55Sj48Ro4+aa99TGEDJzsvPHpZjrp4Q06FddNBQljsrDcl
         iBHja0r32U98b3pnPvr87/Ic/OddTzkz8PkBKIh4xDEQmAI/rAN6PlR+ZENyrF0fYmpX
         CgcRuuVqvdafQiKlpvoG/T0foddw/kIyZOlwXFyDlxQliUYanWtTMp/NZoRcI30pAXoZ
         m4BA==
X-Forwarded-Encrypted: i=1; AL+hErE/cUK5dhQ8bmh8aW6bN5+Vj2I3kdcP/Q5y5tQWO2HhlCEi+8BV5D+YqPeV4t5VrL8F22cT8x/uPvYAaIf8@lists.infradead.org
X-Gm-Message-State: APuU4Z882PPW3ZCwQ143fMPkN41TnxacTxZKtI/J/zYVkEdN3c+MNIXq
	CJJwi5p20SEU5RDNhdtKREUBh8y0LvgCvoz5PzYR+L7rbDH8L5pL2PriYcEEWPCLQEY=
X-Gm-Gg: AZFdTZfCYyQiwIooI6k9Kkt3Pg1+bHEkfJOmq1N/K43kVgj3DVZLBm8tAcm/vV40sC3
	X9r4ZeXRyxPwSOFQirivC9HxHhdda6eY569gvcE+hY6jgigQ29avkcuavEnRt4m9Yp+k4rWOoMp
	9K8bh+cdFHyioqbGvYrGnnOsNhgoM0BSo6CoRQJnZ3yPPf9epenO4doh+uK7R32OiDQsSg1Q9L2
	xfZnvDMAPNnd8q9x9kL8C6QzV4zXuK7d838Jb8J1MCzI91m6YMgtAdjS6FgXB9uI7OfP1PYhg8K
	BHkvKFcS2hr1SIJIisA/EAIiaaCbUJ3LJPMNU+Siip2qwUlQcSF4jRDfMHw3bzyjnWBK3jj9wP/
	xbtGGOjHypdTyGT/m4tbUDC34fXuB3pdCtzZlDHuCks2hK7yoPdS/xzwVz11DomzNSWvWLJEQ/n
	OaTYSCcRonTXV3qL6pBytqVpa9sQHyG9WEz13GhO6I14qtdCeGCG+RttcDAuMjE/nY3/kV14evp
	RUXkx37wiS3VCFAPlPCEtbJLJK1EQPpuzcsX/qS2hJN6g3ok0IpxiYLsQ5KNRnOSXcoIKLt5KOr
	YhNGlPvtv9OUM4ulS98yZ5InyA32O8yCXAqiwzsH7lIVq/izgwse2G/I8MMRi6pKp+e97hOS16/
	MpG+Vbu0=
X-Received: by 2002:a05:600c:6298:b0:4a2:191f:7cbd with SMTP id 5b1f17b1804b1-4bbeb8776a6mr280886315e9.11.1796747312806;
        Tue, 08 Dec 2026 08:28:32 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5? ([2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc08e0c76esm61381985e9.2.2026.12.08.08.28.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:28:32 -0800 (PST)
Message-ID: <f316cd1b-8968-4a92-ae7f-0c7880d8b4ff@linaro.org>
Date: Tue, 8 Dec 2026 17:28:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: neil.armstrong@linaro.org
Subject: Re: [PATCH v5 01/11] drm/meson: honor framebuffer offsets for the
 primary plane
To: sashiko-reviews@lists.linux.dev,
 Guillaume La Roque <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
 <20261207-meson-g12a-osd2-v5-1-b51b88720aa7@baylibre.com>
 <sashiko-outbox-254617@kernel.org>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <sashiko-outbox-254617@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_082836_056960_F9A7DAE9 
X-CRM114-Status: GOOD (  13.83  )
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
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 18:32, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/meson: undocumented core drm_gem_fb_prepare() API bundled in
>    driver fix
> --
> 
> commit d0c351326ae12c7b8da333d5bb09b1cc23ae438d
> Author: Guillaume La Roque <glaroque@baylibre.com>
> 
> drm/meson: honor framebuffer offsets for the primary plane
> 
> This commit adds framebuffer offset handling and alignment checks for the
> Meson primary plane, validates AFBC buffer bounds before registering the
> framebuffer, and programs the superblock-aligned height on G12A.
> 
>> diff --git a/drivers/gpu/drm/drm_gem_framebuffer_helper.c b/drivers/gpu/drm/drm_gem_framebuffer_helper.c
>> index 88808e972cc15..4468de3a94604 100644
>> --- a/drivers/gpu/drm/drm_gem_framebuffer_helper.c
>> +++ b/drivers/gpu/drm/drm_gem_framebuffer_helper.c
> 
> [ ... ]
> 
>> -int drm_gem_fb_init_with_funcs(struct drm_device *dev,
>> -			       struct drm_framebuffer *fb,
>> -			       struct drm_file *file,
>> -			       const struct drm_format_info *info,
>> -			       const struct drm_mode_fb_cmd2 *mode_cmd,
>> -			       const struct drm_framebuffer_funcs *funcs)
>> +int drm_gem_fb_prepare(struct drm_device *dev, struct drm_framebuffer *fb,
>> +		       struct drm_file *file, const struct drm_format_info *info,
>> +		       const struct drm_mode_fb_cmd2 *mode_cmd)
> 
> [ ... ]
> 
>> +EXPORT_SYMBOL_GPL(drm_gem_fb_prepare);
> 
> [Severity: Low]
> Should the DRM core helper changes be split into a separate prerequisite
> commit?
> 
> This patch is titled as a drm/meson fix with Fixes: bbbe775ec5b5 ("drm: Add
> support for Amlogic Meson Graphic Controller"), yet it exports the new
> drm_gem_fb_prepare() helper and changes drm_gem_fb_afbc_init() preconditions
> without mentioning either in the changelog.
> 
> Bundling a new exported DRM core API into a driver fix reduces core review
> visibility and complicates stable backports.
> 
> Also, meson_fb_create() checks afbc->offset + afbc->afbc_size locally rather
> than handling afbc_fb->offset in drm_gem_fb_afbc_init().  A prerequisite
> drm/gem-fb-helper commit could add drm_gem_fb_prepare() and that offset check,
> keeping the drm/meson fix self-contained.
> 

Send a followup patchset introducing a common helper.

Neil

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
