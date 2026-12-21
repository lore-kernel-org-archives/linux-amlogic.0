Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C764D606A31A
	for <linux-amlogic@archiver.kernel.org>; Mon, 21 Dec 2026 13:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kAP7gAQz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Nx1ffYi8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XOV4VcbW3aRHO37C4jTZ7eGC6Uk1g6Uggb4KX2aRuC8=; b=kAP7gAQzR6tFL6+gz7BRL6q3bn
	JGeHwvksxHZ2GR+I2MgME+N+kRoq4ibU74ALhSsvl5LMelB6ZOIg3d4+ozQZaFppm+CDb84944X4r
	bCMt3tq9fgL/r8E2hzSCDRUx2wr3G44Nm9mtw5zkqh6NBWw5LtCwZkcdKHlqHwMLZnjSBeuo7tM8J
	P3DsyTA9UisDb/6x0RWPZsV33V6CPu6UtAtcayDStZcvO5hu7PriZKZTZMD+aLMGlsAod2wb4OIPw
	Z1l1+PvZEriQ/DwdQyl7PDVdabwxg9QK8FswzKs0WTEfNaa7MVstVG6EJvn/thLgaidaVDtYiSoGY
	8a6J9fyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdWv-000000089V1-3w6W;
	Mon, 21 Dec 2026 13:34:21 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdWt-000000089Td-3m8z
	for linux-amlogic@lists.infradead.org;
	Mon, 21 Dec 2026 13:34:21 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bd999df950so30146745e9.3
        for <linux-amlogic@lists.infradead.org>; Mon, 21 Dec 2026 05:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797860058; x=1798464858; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9AFpKTUzUXuYsgM5o82Jp8JF+k0I5ntTiMGTcRPapEQ=;
        b=Nx1ffYi8Xb39qYvpPWCrA91fnxdHo3Seba2cNaWmILe0W0fHn05K9DOnx+QUuQA0Ti
         3M6LYOMtabctaSW/ey8Wh3RCUj/Tz1N56iELQbp1zSKAPF0OLINTmMyTClrrZzOK/ztJ
         Yo2EzEOh0wLJg0FgpBnuXaVp7DrMzxmI/+PdUnGSJ6ygdj03/+pI29Y1TQGCLVbykGb+
         RId6E/X+Dtsgu6aRwghhkNi8ycTGYmrNQdnC1SNfpS2o7R5JexdgmTO3xGDkL+q0U7r3
         3aVg6tZpt5iLlZONCmvK95EgGEI4DqkpCfz8OkM/4DzjMNGff1MMnyicK4owK43EqVJo
         E9nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860058; x=1798464858;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9AFpKTUzUXuYsgM5o82Jp8JF+k0I5ntTiMGTcRPapEQ=;
        b=WJ64FSQEmaZnhXFmLjCSZMWvKt9xuUuN5m1Yf67vprrGUrQaXo8yUMMb5eN/FgFAoR
         pvnaVHxYa3Giqny976Z4OJ4R0jydxk6OJ3k+IzcYGaOvy+zF9kTvtOYb00GZQQnm9kcj
         XwAwCFboLZuzBTZXG6WZtGmG1KuHeJOTJPo5yPuImkfWN5ALXfJWbEl3V1/fvdnBGJks
         XMPXXEpqZuRmk1FgX/WORba2SdxOlVM4ABhMvptZxtppwfLijFymijfZeDd7DIq31rVE
         h6QJo6UU9bWJ6THqt5/IeA0m/ZpvYpCGyG6PH6mZUkOdt6TycgeC7iAZ4JRHgNIpWmMi
         SGUw==
X-Forwarded-Encrypted: i=1; AL+hErFr9XBX66u9qk/lud7JDurE9JKWT2V2vV+j1SeR7CjO2kZFukpmUG44jhZ4zTyXxTPve9nDkoLqwGJ3A/0o@lists.infradead.org
X-Gm-Message-State: AB4q+uHkZ/6dZy3qq0tvV3pXNnjRLl+y8T77F2ki1HWurJkUiNj33lsi
	gWaw+xUjpGIFfo858AuerLqDjXvYOjgAcugqxx4c5K1/0l/rIgjqihPWVu7ou0khU5TpvO8lkp7
	0iHHa
X-Gm-Gg: AZFdTZd8d9iBFuvmKoqqQ9KQl3wwDADFYRmadHRqql331IkhYSpg9QQJa0vJZeVoxVZ
	38R8JCzIgA7TMvIcrBPtqewlHuN367gDBs3QKTt+mRB2lD915UCnELSXk6us6qW3nkSbPnKIPzT
	lPUIENWO90bfdBzky7n6BdFztzRHnQpCKr+rt1maTaO/VbEU/KJ0Pbtb1IHn57JBsVjC2VlRBYU
	Mngab6D4WefV1zQNJadCiWGBi0NieReuNflmSptOPSejAOmk4GYwMUozekkNjgauBDIquIrnHAN
	BwGVitywNB7uSXm8nBN4Vwuj+kenzX6MoPQRJ4ih0C2SmrzzeH7Ir/OaqE/JL7/QJqEh3BJ2fYx
	32hjuXnW9k8WqanD7oqj+sLnMbbMBIhoLfzTJCOOGqhprUAUkxGLLvbZQrk3OP3ewESg/PVV5Ud
	j04rzs9+z88hCWWuV6Yp4byCXzQ9Bvppp9pF3enNHowbe0/8YjL4d9jFtk8zqNm30lIiK5mBMIe
	LzILWtoexL9QUOul49q+qlIEtZ+ROGMuG2Rk3UzT+IZwH/3wUOoYj1YU9jVvJ+HOd3ZHC56QaS8
	JGGRTuFKPUfuhDmlMLhV2y8cgWWAKZ/d7sMJV+JSkrcuMUrfs1VNBlBJeqHHscGwynlgpOIKeUE
	6wcMTUFP9hPCwhxIDxbMtcE0cRW/0SQ==
X-Received: by 2002:a05:600c:698c:b0:4bd:b787:3d6c with SMTP id 5b1f17b1804b1-4bdb7873e21mr92786595e9.12.1797860057883;
        Mon, 21 Dec 2026 05:34:17 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:d9b7:c1c2:fab8:b7c5? ([2a01:e0a:106d:1080:d9b7:c1c2:fab8:b7c5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm223235525e9.0.2026.12.21.05.34.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:34:17 -0800 (PST)
Message-ID: <be1dd84f-899e-47ab-9a14-65c7c36e0e40@linaro.org>
Date: Mon, 21 Dec 2026 14:34:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 0/5] drm/meson: Add RDMA channel support
To: Ao Xu <ao.xu@amlogic.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261218-meson-rdma-v1-0-274311e2dcf7@amlogic.com>
 <1aac87a1-3852-4f86-8a7c-73d0ce66bc84@amlogic.com>
 <0827917d-8b5f-499a-bed5-4858efbeeec2@linaro.org>
 <7bdd0966-9833-4e39-9928-5ca9dc946cc9@amlogic.com>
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
In-Reply-To: <7bdd0966-9833-4e39-9928-5ca9dc946cc9@amlogic.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_053419_995906_4929D932 
X-CRM114-Status: GOOD (  22.81  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTIvMjEvMjYgMTI6NDEsIEFvIFh1IHdyb3RlOgo+IEhpIE5laWwsCj4gCj4gVGhhbmtzIGZv
ciB5b3VyIHJldmlldy4KPiAKPiBUaGUgbW90aXZhdGlvbiBmb3IgdGhpcyBSRE1BIHJlZmFjdG9y
aW5nIGlzIG5vdCBsaW1pdGVkIHRvIE1hbGkgQUZCQy4KPiAKPiBPbiBuZXdlciBBbWxvZ2ljIFNv
Q3MsIHNvbWUgUkRNQSBjb250cm9sIHJlZ2lzdGVyIGJpdHMgaGF2ZSBjaGFuZ2VkLiBBbHNvLCBk
aWZmZXJlbnQgVlBVIG1vZHVsZXMgbWF5IG5lZWQgdG8gdXNlIGRpZmZlcmVudCBSRE1BIGNoYW5u
ZWxzLCBzbyBJIGludHJvZHVjZWQgUkRNQSBjaGFubmVsIG1hbmFnZW1lbnQgdG8gYWNjb21tb2Rh
dGUgdGhlc2UgaGFyZHdhcmUgZGlmZmVyZW5jZXMuCj4gCj4gSW4gYWRkaXRpb24gdG8gTWFsaSBB
RkJDLCBvdGhlciBibG9ja3MgaW4gdGhlIE9TRCBhbmQgdmlkZW8gcGlwZWxpbmVzIHdpbGwgYWxz
byB1c2UgdGhlIG5ldyBSRE1BIGludGVyZmFjZSBmb3IgcmVnaXN0ZXIgd3JpdGVzLgo+IAo+IExv
b2tpbmcgYWhlYWQsIFZESU4gbWF5IGJlIGltcGxlbWVudGVkIHVzaW5nIHRoZSBWNEwyIGZyYW1l
d29yayBhbmQgd2lsbCBsaWtlbHkgbmVlZCBSRE1BIHN1cHBvcnQgYXMgd2VsbC4KPiAKPiBHaXZl
biB0aGF0IFJETUEgbWF5IGJlIHNoYXJlZCBieSBib3RoIERSTSBhbmQgVjRMMiBkcml2ZXJzLCBJ
J20gd29uZGVyaW5nIHdoZXRoZXIgaXQgd291bGQgbWFrZSBzZW5zZSB0byBtb3ZlIHRoZSBSRE1B
IGltcGxlbWVudGF0aW9uIG91dHNpZGUgdGhlIERSTSBkaXJlY3RvcnksIHNpbWlsYXIgdG8gdGhl
IGV4aXN0aW5nIE1lc29uIENhbnZhcyBkcml2ZXIuCgpZZXMgcHJvYmFibHksIG5vdCBzdXJlIHdo
ZXJlIGl0IGNvdWxkIGJlIGFwcHJvcHJpYXRlIHRvIG1vdmUgdGhlIFJEQU0gc2luY2UgaXQgd291
bGQgbm90IHJlYWxseSBmaXQgdGhlIERNQSBmcmFtZXdvcmsuCgpNb3N0IG9mIHRoZSBIVyB2ZW5k
b3JzIHByb3ZpZGVzIGEgc2ltaWxhciBSRE1BIEhXLCBsaWtlIE1lZGlhdGVrIChkcml2ZXJzL3Nv
Yy9tZWRpYXRlay9tdGstY21kcS1oZWxwZXIuYyksIHNvIHBlcmhhcHMKYSBuZXcgUkRNQSBmcmFt
ZXdvcmsgd291bGQgYmUgbmVjZXNzYXJ5IHRvIGRlc2NyaWJlIHN1Y2ggSFcuCgpJbiB0aGUgbWVh
bnRpbWUgeWVzIGl0IGNvdWxkIGJlIGFkZGVkIGluIGRyaXZlcnMvc29jL2FtbG9naWMgbGlrZSBj
YW52YXMKCk5laWwKCj4gCj4gSSdkIGFwcHJlY2lhdGUgeW91ciB0aG91Z2h0cyBvbiB0aGlzIGFw
cHJvYWNoLgo+IAo+IAo+IOWcqCAyMDI2LzEyLzE4IDIyOjEwLCBOZWlsIEFybXN0cm9uZyDlhpnp
gZM6Cj4+IFsgRVhURVJOQUwgRU1BSUwgXQo+Pgo+PiBIaSwKPj4KPj4gT24gMTIvMTgvMjYgMTM6
NDEsIEFvIFh1IHdyb3RlOgo+Pj4gU29ycnksIHBsZWFzZSBpZ25vcmUgdGhpcyBwYXRjaCBzZXJp
ZXMuIFRoZSBzdWJzZXF1ZW50IFJETUEgYW5kIFZQVSBwaXBlbGluZSByZWZhY3RvcmluZyB3aWxs
IGJlIGNvbWJpbmVkIGludG8gYSBzaW5nbGUgcGF0Y2ggc2VyaWVzLgo+Pgo+PiBJIGRpZCBhIHF1
aWNrIHJldmlldywgYW5kIHdoeSB0aGUgY3VycmVudCBSRE1BIGNvZGUgaXMgY29tcGxldGVseSBp
Z25vcmVkLgo+Pgo+PiBQbGVhc2UgdGFrZSBpbiBhY2NvdW50IHRoZSBjdXJyZW50IFJEQU0gY29k
ZSB1c2luZyBjaGFubmVsMSB0byB3cml0ZSB0aGUgT1NECj4+IGFmYmMgb24gb24gRzEycyB3aXRo
IHRoZSBNYWxpIEFGQkMgSVAgYmxvY2suCj4+Cj4+IFNvIGlmIHlvdSBpbnRyb2R1Y2UgYW4gZXh0
ZW5kZWQgUkRNQSBzdXBwb3J0LCB3aGljaCBpcyBncmVhdCwgYWxzbyBtb3ZlIHRoZQo+PiBjdXJy
ZW50IHVzZSB0byB1c2UgdGhlIG5ldyBSRE1BIGltcGxlbWVudGF0aW9uLgo+Pgo+PiBOZWlsCj4+
Cj4+Pgo+Pj4g5ZyoIDIwMjYvMTIvMTggMTY6MDksIEFvIFh1IHZpYSBCNCBSZWxheSDlhpnpgZM6
Cj4+Pj4gWyBFWFRFUk5BTCBFTUFJTCBdCj4+Pj4KPj4+PiBIaSBhbGwsCj4+Pj4KPj4+PiBUaGlz
IHNlcmllcyBhZGRzIFJETUEgKFJlZ2lzdGVyIERNQSkgY2hhbm5lbCBtYW5hZ2VtZW50IHN1cHBv
cnQgZm9yIHRoZQo+Pj4+IEFtbG9naWMgTWVzb24gVlBVIGRyaXZlciwgYWxvbmcgd2l0aCB0aGUg
bmVjZXNzYXJ5IGRldmljZSB0cmVlIGJpbmRpbmdzCj4+Pj4gYW5kIERUUyB1cGRhdGVzLgo+Pj4+
Cj4+Pj4gVGhlIEFtbG9naWMgVlBVIGVtYmVkcyBhIFJlZ2lzdGVyIERNQSBlbmdpbmUgdGhhdCBj
YW4gcmVwbGF5IHJlZ2lzdGVyCj4+Pj4gd3JpdGVzIG9uIFZTWU5DIGV2ZW50cy4gT24gR1ggYW5k
IEcxMiBTb0NzLCB0aGUgUkRNQSBjb21wbGV0aW9uIGludGVycnVwdAo+Pj4+IGlzIGEgc2VwYXJh
dGUgR0lDIFNQSSAoU1BJIDg5KSBpbiBhZGRpdGlvbiB0byB0aGUgZXhpc3RpbmcgVkVOQyBWU1lO
Qwo+Pj4+IGludGVycnVwdCAoU1BJIDMpLiBUaGUgY3VycmVudCBiaW5kaW5nIHJlc3RyaWN0cyB0
aGUgVlBVIG5vZGUgdG8gYSBzaW5nbGUKPj4+PiBpbnRlcnJ1cHQsIGFuZCB0aGUgZHJpdmVyIGhh
cyBubyBpbmZyYXN0cnVjdHVyZSB0byBtYW5hZ2UgUkRNQSBjaGFubmVscy4KPj4+Pgo+Pj4+IFNp
Z25lZC1vZmYtYnk6IEFvIFh1IDxhby54dUBhbWxvZ2ljLmNvbT4KPj4+PiAtLS0KPj4+PiBBbyBY
dSAoNSk6Cj4+Pj4gwqDCoMKgwqDCoMKgIGR0LWJpbmRpbmdzOiBkaXNwbGF5OiBtZXNvbi12cHU6
IGFsbG93IFJETUEgaW50ZXJydXB0Cj4+Pj4gwqDCoMKgwqDCoMKgIGRybS9tZXNvbjogQWRkIFJE
TUEgY2hhbm5lbCBtYW5hZ2VtZW50Cj4+Pj4gwqDCoMKgwqDCoMKgIGRybS9tZXNvbjogQWRkIFJE
TUEgcmVnaXN0ZXIgYnVmZmVyIG1hbmFnZW1lbnQKPj4+PiDCoMKgwqDCoMKgwqAgZHJtL21lc29u
OiBBZGQgUkRNQSBjaGFubmVsIGhhcmR3YXJlIGNvbmZpZ3VyYXRpb24KPj4+PiDCoMKgwqDCoMKg
wqAgYXJtNjQ6IGR0czogYW1sb2dpYzogYWRkIFJETUEgaW50ZXJydXB0IHRvIFZQVSBub2Rlcwo+
Pj4+Cj4+Pj4gwqAgLi4uL2JpbmRpbmdzL2Rpc3BsYXkvYW1sb2dpYyxtZXNvbi12cHUueWFtbMKg
wqDCoMKgwqDCoMKgIHzCoCAxMSArLQo+Pj4+IMKgIGFyY2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dp
Yy9tZXNvbi1nMTItY29tbW9uLmR0c2nCoCB8wqDCoCA0ICstCj4+Pj4gwqAgYXJjaC9hcm02NC9i
b290L2R0cy9hbWxvZ2ljL21lc29uLWd4LmR0c2nCoMKgwqDCoMKgwqDCoMKgwqAgfMKgwqAgNCAr
LQo+Pj4+IMKgIGRyaXZlcnMvZ3B1L2RybS9tZXNvbi9tZXNvbl9kcnYuaMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqAgfMKgwqAgMiArCj4+Pj4gwqAgZHJpdmVycy9ncHUvZHJtL21l
c29uL21lc29uX3JkbWEuY8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHwgNjAxICsr
KysrKysrKysrKysrKysrKysrKwo+Pj4+IMKgIGRyaXZlcnMvZ3B1L2RybS9tZXNvbi9tZXNvbl9y
ZG1hLmjCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB8wqAgMzQgKy0KPj4+PiDCoCA2
IGZpbGVzIGNoYW5nZWQsIDY1MiBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQo+Pj4+IC0t
LQo+Pj4+IGJhc2UtY29tbWl0OiA0ZWM2YmM4MGNjZTE1MzRmZTAyYWQxMGYwMzFhNDc5NTJiN2Fm
ZmE3Cj4+Pj4gY2hhbmdlLWlkOiAyMDI2MTIxOC1tZXNvbi1yZG1hLWYxMjEzMWNlMzViMQo+Pj4+
Cj4+Pj4gQmVzdCByZWdhcmRzLAo+Pj4+IC0tIAo+Pj4+IEFvIFh1IDxhby54dUBhbWxvZ2ljLmNv
bT4KPj4+Pgo+Pj4+Cj4+CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5p
bmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8v
bGludXgtYW1sb2dpYwo=
