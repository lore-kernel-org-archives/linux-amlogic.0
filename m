Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BA74606A32E
	for <linux-amlogic@archiver.kernel.org>; Tue,  1 Dec 2026 08:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O3XfFee5;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yN3GOaxo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KQhQeLYk1wsOBkZK0expMLOl0HRfBMY5v/3EzQt4kGo=; b=O3XfFee5gJ4ulYrreBg+STslK4
	SkNsddKIqsT5NpioBtP00nrkzMYXW0ASchh/ivJ1JtBhTx7E51gHepS8rRdBTuZZ76l4HLOeiCUwj
	d3omTydlFJ9YPnxzB8S+TVqZdMRrpbWshkNvBadjwmtl46zk3D2l8UY0fdG3sAer5oFcvATO4ohah
	W62nUBp753TA4pRjB2JkLd+zXGRSGdE5VW7R9AZhPrcw3obkNj5XWEwTJkFLi39ZByUcTa1UVsWiV
	lsPumdx5g+s7NfHIRLfqNGFXEz+a7xgqs3BQWSwR1NDH6uqX4NE555hir/zQQlyEO92xbvD19F7Gy
	Xm6vFbzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJ7X-00000006ytQ-3QbU;
	Tue, 01 Dec 2026 08:21:51 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJ7Q-00000006ypv-0YzZ
	for linux-amlogic@lists.infradead.org;
	Tue, 01 Dec 2026 08:21:46 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so602086f8f.1
        for <linux-amlogic@lists.infradead.org>; Tue, 01 Dec 2026 00:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796113302; x=1796718102; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qmX1nuDJpKtOEZe6dT2v1Dg6R+iv30OE8hu+LbGsOBk=;
        b=yN3GOaxofSLDpJHOrfbMgUm5dh+gnofB0EarUsCd7YhPHcS2A+zL1Swp7V/GEp9WLM
         BYDEoaVZ+nacEp59v4HEh0NDiSVQR4FD8zXE6Kd46WpR8lwZFS/ZgfB9ETCR2p1TY49+
         jwVQGAQ/YlkisslFWwEFeunhnDkCCgFQDr1hqx/b7RdAuuyY9c7h0X/z9uvBvThB3rbv
         PFL6g5YsRsDLfbsfWPBDzOcT3Gd60ggkAdRkXV64DdhfQoyGoMJAGbq4OwTiTKqWS30j
         h8InNgz6fKzyaRHvuktfsPW0gpqpxhq7fTybayu40ocg9CS9jBLL2GSLha6ynsGUh6HW
         z/kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113302; x=1796718102;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qmX1nuDJpKtOEZe6dT2v1Dg6R+iv30OE8hu+LbGsOBk=;
        b=JeVkMjf817rTrqSmbPNMvVd++6Z7HbvMr/f4iyns/3LF7B8UL4R1v3Ug6V5z9PABWI
         W5yn9V3y5ffYN23/4pJzWFOyrMVgH7r7TQapwHRqP9lyCaNv3NCiyY/LR9SDVLwrrROh
         ujusyARTXiOOX79o9pn5+cb6E906k2UULhrfGHg0NChLUXmM9/C35WzFPo3Sz0/NRFfA
         n5o5JPAoGBT7NHbEqKAxplVLAMhnhw+uLNp1e++HI+BR0BHYL67DESBtKpfOoscjI2vN
         58BiISanZx2TrSQxTyY4jkO/TtMi+C4YdBsSDpeXlUvvGCTSX0QvfHr6MbcdV3+n8AKt
         Cu7Q==
X-Forwarded-Encrypted: i=1; AL+hErE9FA8GCVaGFXQmvcgB1YepmTFrSrHOpPxRl0zrnS5pS9x5wY5NZfqwR01f35KcBeEllr1WgDrV3fyp8aRf@lists.infradead.org
X-Gm-Message-State: APuU4Z+tHQClvYyXJHnj/PV85+IXo6vlzS09SDuxPLWgcae1M6bZ0maI
	hiZzwNlLyYnndxgWQyDO+HSRFRyRddNTAIj+znH7drnBmx8BYsKUzNsUNuiSUuEpMq0=
X-Gm-Gg: AZFdTZeW4OejYgjNIgtY/6XIqpmFD+vsMA1+AmE6LkaK6/31FwJ3PYgQC+j0vOO2Znm
	6V6KNr/gV3jMpnYiNK39jx2r3SvLm4Z8iU7O/VQCOLAIy4u1IHPo2aww7EhmBXHEh7nApOazMVF
	5Ph8nXD6K9l+U6w8ccLEz4SPLH5anGNDNrrd6fj+S92UzPkmVR9SexB82Vf6eSs6hL4D6usp/MY
	nAjgw+yQ4tMWDMxNI24sTdGuiNQ/R+awExQImuGtkpuA8bTXqcL+9v2g9Tc71eN3FpvXlt505zx
	pbsZFr1IuFrcdPhWDvODadxAN1ZdVlZDNX85KQkwHsLdHYw0G1WUPzE4ivXgUsiGvWjwMwrnCGe
	mNCoESQnKI6VRnbZ31w6uN/7eCYzDDjJUu/4U5nTKmevBXw47YprzIswBgUI35yvIbyWk1ih8xu
	aoutIGyfMJ0J3xxmwXzx7yN/JGebninfFv0CcGKKAcGWWehhSlXqjNgwz70mQnjhQTWucsGP2p7
	G1x/T2lGyYtuXqD5Jo7vjaKgaxSxMkbzMmE6x5PzXPU31Vru0I8ZoxfB+zHgZ272Ei70wZEyQRD
	W5ctjc+bRcNboxZb727K6Cf60BuDm3mbhAFyTBsr0V2Mp1h9JfT4AEWFUxtFotyUov1gmOOO7Y9
	lqxWCJaA=
X-Received: by 2002:a05:6000:454f:b0:4a7:518f:bebc with SMTP id ffacd0b85a97d-4abb225e981mr48821935f8f.25.1796113301823;
        Tue, 01 Dec 2026 00:21:41 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:1a4a:b6e3:6c45:fba8? ([2a01:e0a:106d:1080:1a4a:b6e3:6c45:fba8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2050f1sm67490582f8f.38.2026.12.01.00.21.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 00:21:41 -0800 (PST)
Message-ID: <7d819864-6493-4fa2-8455-47998ef78bda@linaro.org>
Date: Tue, 1 Dec 2026 09:21:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 1/8] drm/meson: honor framebuffer offsets for the primary
 plane
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
 <20261130-meson-g12a-osd2-v1-1-aa982300c20e@baylibre.com>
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
In-Reply-To: <20261130-meson-g12a-osd2-v1-1-aa982300c20e@baylibre.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_002144_222046_2916B540 
X-CRM114-Status: GOOD (  12.78  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 22:57, Guillaume La Roque wrote:
> The canvas and AFBC decoder use the GEM object address directly. Include
> the framebuffer plane offset so scanout starts at the requested buffer
                                                                   offset ?

> within the object.
> 
> Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
> ---
>   drivers/gpu/drm/meson/meson_plane.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
> index 76eb8b80ad8a..639234d2f9d4 100644
> --- a/drivers/gpu/drm/meson/meson_plane.c
> +++ b/drivers/gpu/drm/meson/meson_plane.c
> @@ -368,7 +368,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
>   	/* Update Canvas with buffer address */
>   	gem = drm_fb_dma_get_gem_obj(fb, 0);
>   
> -	priv->viu.osd1_addr = gem->dma_addr;
> +	priv->viu.osd1_addr = gem->dma_addr + fb->offsets[0];
>   	priv->viu.osd1_stride = fb->pitches[0];
>   	priv->viu.osd1_height = fb->height;
>   	priv->viu.osd1_width = fb->width;
> 


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
