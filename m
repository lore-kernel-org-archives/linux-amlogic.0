Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F84606A31A
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 11:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LqInm3O8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=G367VSKo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=25yOg/1LuvEXD55h14yQlpEBGAyOcfTU2gZlJL3rQo0=; b=LqInm3O8hXNC+Xb5mpFjIbvBnA
	/M3YhAmoi2qWdSZ2tuceVIQIjU+2ijZSZPmEVBEQc7N8ChUny6RrTuoiEt/F82NHULFg0HdwCln7s
	ibOWcU3zCWLpoGEOJ98r4GnFolVPnAkmKpRVmvy7CZ3ChLctmwvCUOPsvlGVZ/pB8VIVd5ZlzHPa8
	x3aaBlfEjIFV8NsppfYQ7fAsATOQZYPf02ylsp/2ucM83k9TxqKyjuPUhRtshg6JPlGjThB4tmICO
	3i5YPaAGoOG+pMcHI2ZFHkwJzd206R9e4JDBUTvRUa2oIhEbpDim6cw/X6grfwIiKtow4vlEjDSN3
	sOnRReNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYivX-0000000BNM9-1EI9;
	Wed, 02 Dec 2026 11:55:11 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYivR-0000000BNID-2e3b
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 11:55:09 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so8262032f8f.2
        for <linux-amlogic@lists.infradead.org>; Wed, 02 Dec 2026 03:55:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796212502; x=1796817302; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yf2nFkDWWYtDZasO0POAG8tilfFXGwlCpxvdxAOhaGA=;
        b=G367VSKoXLlET6MjBvyajcBY9IA2epRHsZ97Q3J1vaLc3T/Ehxp/BknFjUPjPu71uO
         yCDEjfGZrZkmRnwTaVu3DqtXmzTzEynfao26npazcn0RWUT56S75UhjrSvVQbb7yNds8
         ZDOXEuc5JWUyOoHCGkKpxuZ/yDdfTlZlZ5zGOLst6qn+qCT2bcPC7VOn3lXrxxRT0eIe
         /OAz2wga9mrCNxjmiodzsDWxNUs9God7qaccrj6N1W4rCxAr+OBRWFPvykugGqih0YwV
         89eMLZDAYQ7FHChaM/E21SVYSTGNVXm10FsN9uD0uH9PoeAlgXCcQReBRC6XE//H3q2i
         HsMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212502; x=1796817302;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yf2nFkDWWYtDZasO0POAG8tilfFXGwlCpxvdxAOhaGA=;
        b=Jp/2AS9CNFoQILsRxm8vzqqzTXKfrr7n53ex2K06dd1ugly6ACbxj5bkD0zRRrw+Zh
         N7u9/O57aw2wARm81UsNngmZPbt5eyqOdjsM6B+WDOMM6fszuDBLAi+6N2GtFWJxlDyn
         ysTXG8yqBMuAH/6He9FCAvi+F1rWKTaaHDmjphgGDCAm464gvSteySyzMTasQjA1EJ0d
         ID8gI0/1oLA0WmbYV6ZvHFSgCcOe8N7HXadNbtE3Xrq35NGMCLVIq6vb5RsPc6TvS1t4
         HjBOkthXD2Sk+Kzx1EgJ5qLag0X23wjAJ3gMFWJ8l2DTE7Z3M+tMqVk9KsZ79pGC2oLO
         /hXw==
X-Forwarded-Encrypted: i=1; AL+hErGoSYPopbS3leBlvF5M/nnJHTZO++vDQpktp3JSx4TB0TI5H54oXHHQXQRqy9z2Mqk893VkQnxdaJzuLsgi@lists.infradead.org
X-Gm-Message-State: APuU4Z/ruUkqPqQ+PBU/KfBrLHj/onM/f/UAFqp/4P6wXrsN/ua+9YKg
	ob8kk9EbWsCUY98r7LWg7+VvUXitBDlfHSOdNVTCDyDaIjVECSpd0srcY134kzdx/GA=
X-Gm-Gg: AZFdTZfLvGh6Yic2Z/9lvYT2woNs82DNmAi+asFRHSdkCBhxBfM5GSjMpysDnkzR1oc
	KMKquFpmKA0cZtUMSgkdrAOCsfNS4A3mvRI9ZU93tJXVzapgJ9aXLK3htY8a2PAaGS3eMHAUltn
	7ZM1hGfMYal7f5hFhOng5JJ6WhgkU63Xg0GU7Z863v3Bl5CHAQdar6F3ZQXP+pMTn7UhIimKex1
	wenmI8NkoZXm3YfgEP6Lfg5h5o7C2vUZ85ZBGf4rYHQcUb+W/HCqiEWuFOsukDW8TKR0/gyBP22
	OcRevWmIiRaatxUY1ZliFvLnflEE79tsLh11e0IZOAP5VtQHDD0WP0phoiooNoGSLBe1vaJLHoM
	YxXijs7aekGuwcvWjdwTZeq+ImvXE3aEMXK4ZBvLKBkYrsEfx6ziQxehPwtwRHii482uNYAqOrX
	wKtg3ApqiPCoJSmmA+YsEkcrcZWT9jagb84y+CwDVtv4MOgVCczQOH4tgpzG9CF09OQ0AbQXpvR
	eqesdd9u93bRhYlqEfg764RZ5+M8QIxbwAYn1tTRs+PsrmR9gjaZE5ZaNSGfGOv8D7zQA3z2VUK
	DIdtlbZio6XnCyEJqYRmqHMCYV2qxXHNrl/yyxUS085dGndhFVI+mv7bXXLAwPIZ6kT9kQE+Te1
	mY1ceAKIljhmM+OZbNa3syHbfTEY=
X-Received: by 2002:a05:600c:8b76:b0:4bb:b796:66f8 with SMTP id 5b1f17b1804b1-4bbb7966874mr297087275e9.21.1796212502329;
        Wed, 02 Dec 2026 03:55:02 -0800 (PST)
Received: from ?IPV6:2a01:e0a:e50:3860::642d:5bda? ([2a01:e0a:e50:3860::642d:5bda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88f148aasm442082765e9.0.2026.12.02.03.55.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:55:02 -0800 (PST)
Message-ID: <06626b18-e2fb-4551-a079-2d0f78a30e4d@baylibre.com>
Date: Wed, 2 Dec 2026 12:55:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/8] drm/meson: honor framebuffer offsets for the primary
 plane
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
 <20261130-meson-g12a-osd2-v1-1-aa982300c20e@baylibre.com>
 <7d819864-6493-4fa2-8455-47998ef78bda@linaro.org>
Content-Language: fr
From: Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <7d819864-6493-4fa2-8455-47998ef78bda@linaro.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_035506_021222_BF73BB71 
X-CRM114-Status: GOOD (  11.18  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TGUgMDEvMTIvMjAyNiDDoCAwOToyMSwgTmVpbCBBcm1zdHJvbmcgYSDDqWNyaXTCoDoKPiBPbiAx
MS8zMC8yNiAyMjo1NywgR3VpbGxhdW1lIExhIFJvcXVlIHdyb3RlOgo+PiBUaGUgY2FudmFzIGFu
ZCBBRkJDIGRlY29kZXIgdXNlIHRoZSBHRU0gb2JqZWN0IGFkZHJlc3MgZGlyZWN0bHkuIEluY2x1
ZGUKPj4gdGhlIGZyYW1lYnVmZmVyIHBsYW5lIG9mZnNldCBzbyBzY2Fub3V0IHN0YXJ0cyBhdCB0
aGUgcmVxdWVzdGVkIGJ1ZmZlcgo+IG9mZnNldCA/CnJpZ2h0IGknbGwgZml4IGluIHYyCj4KPj4g
d2l0aGluIHRoZSBvYmplY3QuCj4+Cj4+IEZpeGVzOiBiYmJlNzc1ZWM1YjUgKCJkcm06IEFkZCBz
dXBwb3J0IGZvciBBbWxvZ2ljIE1lc29uIEdyYXBoaWMgCj4+IENvbnRyb2xsZXIiKQo+PiBTaWdu
ZWQtb2ZmLWJ5OiBHdWlsbGF1bWUgTGEgUm9xdWUgPGdsYXJvcXVlQGJheWxpYnJlLmNvbT4KPj4g
LS0tCj4+IMKgIGRyaXZlcnMvZ3B1L2RybS9tZXNvbi9tZXNvbl9wbGFuZS5jIHwgMiArLQo+PiDC
oCAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKPj4KPj4gZGlm
ZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9tZXNvbi9tZXNvbl9wbGFuZS5jIAo+PiBiL2RyaXZl
cnMvZ3B1L2RybS9tZXNvbi9tZXNvbl9wbGFuZS5jCj4+IGluZGV4IDc2ZWI4YjgwYWQ4YS4uNjM5
MjM0ZDJmOWQ0IDEwMDY0NAo+PiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vbWVzb24vbWVzb25fcGxh
bmUuYwo+PiArKysgYi9kcml2ZXJzL2dwdS9kcm0vbWVzb24vbWVzb25fcGxhbmUuYwo+PiBAQCAt
MzY4LDcgKzM2OCw3IEBAIHN0YXRpYyB2b2lkIG1lc29uX3BsYW5lX2F0b21pY191cGRhdGUoc3Ry
dWN0IAo+PiBkcm1fcGxhbmUgKnBsYW5lLAo+PiDCoMKgwqDCoMKgIC8qIFVwZGF0ZSBDYW52YXMg
d2l0aCBidWZmZXIgYWRkcmVzcyAqLwo+PiDCoMKgwqDCoMKgIGdlbSA9IGRybV9mYl9kbWFfZ2V0
X2dlbV9vYmooZmIsIDApOwo+PiDCoCAtwqDCoMKgIHByaXYtPnZpdS5vc2QxX2FkZHIgPSBnZW0t
PmRtYV9hZGRyOwo+PiArwqDCoMKgIHByaXYtPnZpdS5vc2QxX2FkZHIgPSBnZW0tPmRtYV9hZGRy
ICsgZmItPm9mZnNldHNbMF07Cj4+IMKgwqDCoMKgwqAgcHJpdi0+dml1Lm9zZDFfc3RyaWRlID0g
ZmItPnBpdGNoZXNbMF07Cj4+IMKgwqDCoMKgwqAgcHJpdi0+dml1Lm9zZDFfaGVpZ2h0ID0gZmIt
PmhlaWdodDsKPj4gwqDCoMKgwqDCoCBwcml2LT52aXUub3NkMV93aWR0aCA9IGZiLT53aWR0aDsK
Pj4KPgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxp
bnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9y
ZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9n
aWMK
