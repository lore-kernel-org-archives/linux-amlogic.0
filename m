Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D60606A31F
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 19:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L8nx22LL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A6tJyWpl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IRu7Kn81zDGDyvX39RWR1H/LDlDtJhaaQlPrwDrj+Ik=; b=L8nx22LLnU9RVg4GCE1nHen1X1
	HU1Mg4iurHMl++ZEmNHUN6yxG9TsGIMhpS6e3q41+z51R0TMysPAc2uANsjdKAU8EdmbXYidGP8ro
	MAj7arPvwXDuF0HRrTQlZNban3mCHmfdfvk4F6HnG4likkerzsQl5onDTMTA8N+bDn/Jnh3S1oGrh
	XxqBUQYMurwlfEE1if6KB/ke+lNRI+0VgfcsY62+XFBdj0ZHkMeWYWFNx3hS023cCPGHO0RNG6gvi
	DvnVR0qLZ1CTjEdLkvgSN2eoWzi8Fq4sRypDmfDM5XgugYf98cCAmk7z1pVHddx/zWQCPksSpZYI+
	CQsMpwcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizUS-00000006JJ9-0JBZ;
	Wed, 30 Dec 2026 19:37:40 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizUO-00000006JII-3pHJ
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 19:37:38 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so4198895f8f.0
        for <linux-amlogic@lists.infradead.org>; Wed, 30 Dec 2026 11:37:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798659455; x=1799264255; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zn564A1eDm+5CKaR8REkL8DJfMZnuhdWG9QPvLlo42M=;
        b=A6tJyWplie+4gnMKvsWtccsBvXdX+P7i8zLHnzmkT5xBSg/tOH5rhmKEMWfRN4ykv3
         OV5sHng7MrzCpjLfHht7vEd1SBDiXH5O4+dn5LEsLul3U6diuD6acNFjUlujr9HHkb9R
         d8nTXC8sPzFWDaaAmiXnVNoATDBXOx8ldzkzXIEfGoZIDlTheE04ZAUr0f+bUACEzbDy
         BPA23WWS0/mQ4iS29vw41bhxA7pFCPbA8MGGYP+z6+w8WOBSC/BY8vGe7aXp+NDGUUfI
         rvbxkM8LI0bF6Di8H/O8vb4yq6mCxM4UKqaOD+yA9/YmAlUdxt2nexVqlb5VYlr/aDLd
         h/NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659455; x=1799264255;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zn564A1eDm+5CKaR8REkL8DJfMZnuhdWG9QPvLlo42M=;
        b=KhQ3sSqwqhu5BcSO+DfJfjaKHeiJ/FgrNXzlTw9SY0xjRq4NHnqm8k2KMSGdNMvoS4
         ob4Q6fc4BjlJ1jBhc/HTrkUPGD2wxJCd4fMYyZByMrZtmGRk+vDkEV849FgxTzhQgosI
         iwmq3JorKEsQtnaXEIF6i7Niuaof4jze+xgrFmNlWqRhqAJ8OnJ6zVku1lPFjKx8jBoe
         q8/obK2hJF+wXIp4itiywzw4z79PiFW8udBE3wW4Tt6JWUrHaFEK8GX1B3/7ke0M8LQ8
         fkm8M7oKpO8VL6ka6WzUS4WFe5+yHIAqRR/QBlfOJEg/7bHhN7TCHv2P9lQPWzz7etAc
         oWig==
X-Forwarded-Encrypted: i=1; AL+hErHytVre8mn4FrApc1MP3zqXj0vAwsK6WaQIGp1ypnCZBfl4Gq2MgLSXUv5epIJDzpEVR1PljHf0yEsSaxyy@lists.infradead.org
X-Gm-Message-State: AB4q+uGhYxemUmHgY6vtquWV5+Oz+q7S8ugMhn13Dh3u6HGj0kPD01ha
	lWLtSyyDYiI6l0gU4+dRutAS7JnWfDywlaIRTmtIMdv9OsFCjE7NEqN+yUFpSrUcgiz9iamAyO7
	jvQAIy3M=
X-Gm-Gg: AZFdTZeAnTUEyV5s69fS3pgnY+15u36fb5kzmUDMSxQa6p4YtejZTG3/3RwTZVTvNW/
	t5z8beVxnpmkdwYy4aCsoSPLZRRF62TbGuDfXjvs1CgoaceyKP+DTwiwS/MqO6qvjYD6TEOidhH
	ApbmOgv7Y4f+GAMsmoGu3Ua2E+iTcsqGOD8ZMamVGoyiKFmLiLpeZL2U5gtGnuINExg0PKoKMBY
	kwhX1o5n0QtV2aTfMnFX1zP8jgeGai8+KPiYLsdVIbU8i3tBNK6XmPUE1S1u6v+hxLxMNGJ3hw4
	W1O4pS0TAwz7sG+WYZiPa5bBWAwqdCWe74JTrGlyA7NA3n9Kn3OAD6I18ay28mqegaDPOmR0RAE
	2GMd19HNVC8qZaBB7XiLUYk4M89MRDV2ElzTkDc6xcqJWobyyR656BqflHby6RFRqRxI41IbDFd
	Sf4SxSBSrJ5wlQF6Xg9BK38uqWEZQ2REky2uwU4qNc/fwFUHcTH2E8OLFE7/pCdxd0e/6pl9/Ok
	0Zg3RIy+HLl8XYo1Cg7G/VWYg48Fs5U3qr0dAk+a0iJZQy1bo6N5xFjpW6cX+orpUOoxTWTwCtq
	zP50PCiwz0z3T1ZCSdDkeKm3AY8oH/RjC0wWoQyXT69OYIxnwmnNi36ubm5RVQHma8x8jw==
X-Received: by 2002:a5d:5f88:0:b0:4ea:70cc:fbdb with SMTP id ffacd0b85a97d-4effe8b891emr43285611f8f.52.1798659455110;
        Wed, 30 Dec 2026 11:37:35 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f15dfa20e7sm32275700f8f.4.2026.12.30.11.37.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:37:34 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 neil.armstrong@linaro.org
Subject: Re: [PATCH 4/9] clk: report a refused parent switch from
 clk_set_rate()
In-Reply-To: <sashiko-outbox-278496@kernel.org>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-4-3c515a04a7f4@baylibre.com>
 <sashiko-outbox-278496@kernel.org>
Date: Wed, 30 Dec 2026 20:37:33 +0100
Message-ID: <1j1p6ysgoy.fsf@starbuckisacylon.baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_113737_308224_0ED476BB 
X-CRM114-Status: GOOD (  30.42  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpIDE4IERlYyAyMDI2IGF0IDE5OjE5LCBzYXNoaWtvLWJvdEBrZXJuZWwub3JnIHdyb3Rl
OgoKPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBm
b3VuZCAzIHBvdGVudGlhbAo+IGlzc3VlcyB0byBjb25zaWRlcjoKPiAtIFtNZWRpdW1dIGNsazog
d3JvbmcgQUJPUlRfUkFURV9DSEFOR0UgYW5kIHNpbGVudCByYXRlIHVwZGF0ZSBvbgo+ICAgcGFy
dGlhbCBmYWlsdXJlCj4gLSBbTWVkaXVtXSBjbGs6IF9fY2xrX3JlY2FsY19yYXRlcygpIGNvcnJ1
cHRzIGNhY2hlZCByYXRlIG9uIHJ1bnRpbWUgUE0KPiAgIGZhaWx1cmUKPiAtIFtMb3ddIGNsazog
d3JvbmcgRml4ZXMgdHJhaWxlciBmb3IgcnVudGltZSBQTSBmYWlsdXJlIGluCj4gICBjbGtfY2hh
bmdlX3JhdGUoKQo+IC0tCj4KPiBjb21taXQgMjEyNWEwMmE0NmM4ZDMwNjZmM2MzNGI4Mjk1MTNj
NjhhYTUyYjAyNgo+IEF1dGhvcjogSmVyb21lIEJydW5ldCA8amJydW5ldEBiYXlsaWJyZS5jb20+
Cj4KPj4gY2xrOiByZXBvcnQgYSByZWZ1c2VkIHBhcmVudCBzd2l0Y2ggZnJvbSBjbGtfc2V0X3Jh
dGUoKQo+Pgo+PiBUaGUgaGFyZHdhcmUgY2FuIHJlZnVzZSBhIHBhcmVudCBzd2l0Y2ggZHVyaW5n
IGEgcmF0ZSBjaGFuZ2UuIEluIHRoaXMKPj4gY2FzZSwgY2xrX2NoYW5nZV9yYXRlKCkgY29udGlu
dWVzIGFzIGlmIHRoZSBjbG9jayBoYXMgdGhlIG5ldyBwYXJlbnQsCj4+IGFuZCBjbGtfc2V0X3Jh
dGUoKSByZXR1cm5zIDAuIEEgZmFpbHVyZSBvZiBjbGtfcG1fcnVudGltZV9nZXQoKSBpcyBhbHNv
Cj4+IHNpbGVudC4gSW4gdGhlIHR3byBjYXNlcywgdGhlIG5vdGlmaWVycyB0aGF0IGdvdCBQUkVf
UkFURV9DSEFOR0UgZ2V0Cj4+IFBPU1RfUkFURV9DSEFOR0UgZm9yIGEgY2hhbmdlIHRoYXQgZGlk
IG5vdCBvY2N1ciwgb3IgZ2V0IG5vIG90aGVyIGV2ZW50Lgo+Pgo+PiBSZXR1cm4gdGhlIGZpcnN0
IGVycm9yIGZyb20gY2xrX2NoYW5nZV9yYXRlKCkuIFRoZSBjbG9jayB0aGF0IGNhbm5vdAo+PiBj
aGFuZ2UgYW5kIHRoZSBjbG9ja3MgYmVsb3cgaXQgZ2V0IEFCT1JUX1JBVEVfQ0hBTkdFLiBUaGUg
cmVtYWluaW5nIHBhcnQKPj4gb2YgdGhlIHBsYW4gaXMgc3RpbGwgYXBwbGllZCwgYW5kIHRoZSBy
YXRlcyBhcmUgdGhlbiByZWNhbGN1bGF0ZWQuCj4+Cj4+IFRoZSBwYXJlbnQgdGhhdCBDTEtfT1BT
X1BBUkVOVF9FTkFCTEUgZW5hYmxlcyBpcyBub3cgcmVsZWFzZWQgYmVmb3JlIHRoZQo+PiBjbG9j
ayBpcyBnYXRlZCBhZ2Fpbi4gVGhpcyBoYXMgbm8gZWZmZWN0IG9uIHRoZSBoYXJkd2FyZSwgYmVj
YXVzZSBhbgo+PiBlbmFibGVkIGNsb2NrIGtlZXBzIGl0cyBwYXJlbnQgZW5hYmxlZC4KPj4KPj4g
Rml4ZXM6IDcxNDcyYzBjMDZjZiAoImNsazogYWRkIHN1cHBvcnQgZm9yIGNsb2NrIHJlcGFyZW50
IG9uIHNldF9yYXRlIikKPj4gRml4ZXM6IDlhMzRiNDUzOTdlNSAoImNsazogQWRkIHN1cHBvcnQg
Zm9yIHJ1bnRpbWUgUE0iKQo+PiBTaWduZWQtb2ZmLWJ5OiBKZXJvbWUgQnJ1bmV0IDxqYnJ1bmV0
QGJheWxpYnJlLmNvbT4KPgo+IFtTZXZlcml0eTogTG93XQo+IENvbW1pdCA5YTM0YjQ1Mzk3ZTUg
KCJjbGs6IEFkZCBzdXBwb3J0IGZvciBydW50aW1lIFBNIikgZGlkIG5vdCB0b3VjaAo+IGNsa19j
aGFuZ2VfcmF0ZSgpLiAgVGhlIHNpbGVudCBjbGtfcG1fcnVudGltZV9nZXQoKSByZXR1cm4gaW4K
PiBjbGtfY2hhbmdlX3JhdGUoKSB3YXMgaW50cm9kdWNlZCBsYXRlciwgc28gc2hvdWxkIHRoZSBz
ZWNvbmQgRml4ZXMgdGFnIGJlOgo+Cj4gICBGaXhlczogNTg4ZmI1NGIwY2M1ICgiY2xrOiBNYW5h
Z2UgcHJvcGVyIHJ1bnRpbWUgUE0gc3RhdGUgaW4gY2xrX2NoYW5nZV9yYXRlKCkiKQo+Cj4+IGRp
ZmYgLS1naXQgYS9kcml2ZXJzL2Nsay9jbGsuYyBiL2RyaXZlcnMvY2xrL2Nsay5jCj4+IGluZGV4
IDE2Y2E1MWVhZTc1MDcuLjgxNmExZDRkYWM2ZmMgMTAwNjQ0Cj4+IC0tLSBhL2RyaXZlcnMvY2xr
L2Nsay5jCj4+ICsrKyBiL2RyaXZlcnMvY2xrL2Nsay5jCj4KPiBbIC4uLiBdCj4KPj4gQEAgLTI1
NDksMTQgKzI1NzQsMjcgQEAgc3RhdGljIHZvaWQgY2xrX2NoYW5nZV9yYXRlKHN0cnVjdCBjbGtf
Y29yZSAqY29yZSkKPgo+IFsgLi4uIF0KPgo+PiArYWJvcnQ6Cj4+ICsJY2xrX3Byb3BhZ2F0ZV9y
YXRlX2NoYW5nZShjb3JlLCBBQk9SVF9SQVRFX0NIQU5HRSk7Cj4+ICsKPj4gKwlyZXR1cm4gcmV0
Owo+PiAgfQo+Cj4gW1NldmVyaXR5OiBNZWRpdW1dCj4gQ2FuIHRoaXMgc2VuZCBBQk9SVF9SQVRF
X0NIQU5HRSB0byBjbG9ja3Mgd2hvc2UgcmF0ZSBhY3R1YWxseSBjaGFuZ2VkLAo+IGxlYXZpbmcg
dGhlaXIgbm90aWZpZXJzIG91dCBvZiBzeW5jIHdpdGggdGhlIGhhcmR3YXJlPwoKWWVzLCBidXQg
dGhpcyBpcyBhIGxpbWl0IG9mIHRoZSBub3RpZmllcnMuIFRoZXkgaGF2ZSBubyBldmVudCBmb3Ig
YQpjaGFuZ2UgdGhhdCBpcyBhYm9ydGVkIHdoaWxlIHRoZSByYXRlIHN0aWxsIG1vdmVzLiBBIFBP
U1RfUkFURV9DSEFOR0UKYWZ0ZXIgdGhlIEFCT1JUX1JBVEVfQ0hBTkdFIHdvdWxkIGJlIGEgc2Vj
b25kIGFuc3dlciB0byBhIHNpbmdsZQpQUkVfUkFURV9DSEFOR0UsIHdoaWNoIHNvbWUgZHJpdmVy
cyB3b3VsZCBub3Qgc3VwcG9ydC4gQSBuZXcKUFJFX1JBVEVfQ0hBTkdFIHdvdWxkIG9mZmVyIGEg
dmV0byBvbiBhIGNoYW5nZSB0aGF0IGlzIGFscmVhZHkgZG9uZS4KCldlIGRvbid0IGhhdmUgYSBw
cm9wZXIgd2F5IHRvIGV4ZWN1dGUgYSByb2xsYmFjaywgZXNwZWNpYWxseSB3aXRoIHNvbWUKZHJp
dmVyIGhhY2tpbmcgdGhlIHRvcG9sb2d5IGR1cmluZyB0aGUgd2FsayAobGlrZSBpbiBub3RpZmll
cnMpLgpUaGlzIGlzIGEgcHJlLWV4aXN0aW5nIHByb2JsZW0gdW5mb3J0dW5hdGVseS4KCj4KPiBJ
ZiBhbiBhbmNlc3RvciB1bmRlciB0b3AgaGFzIGFscmVhZHkgYmVlbiByZXByb2dyYW1tZWQgYW5k
IGEgZGVzY2VuZGFudAo+IGZhaWxzIGNsa19wbV9ydW50aW1lX2dldCgpLCB0aGF0IGRlc2NlbmRh
bnQgc3VidHJlZSBpcyBub3cgcnVubmluZyBhdCBhCj4gbmV3IHJhdGUuICBUaGlzIHBhdGggc2Vu
ZHMgQUJPUlRfUkFURV9DSEFOR0UgdG8gaXQsIGFuZAo+IGNsa19jb3JlX3NldF9yYXRlX25vbG9j
aygpIHRoZW4gY2FsbHMgX19jbGtfcmVjYWxjX3JhdGVzKHRvcCwgZmFsc2UsIDApLgo+Cj4gQmVj
YXVzZSBtc2cgaXMgMCwgX19jbGtfcmVjYWxjX3JhdGVzKCkgdXBkYXRlcyBjb3JlLT5yYXRlIHdp
dGhvdXQgZmlyaW5nCj4gUE9TVF9SQVRFX0NIQU5HRS4gIE5vdGlmaWVyIGNvbnN1bWVycyBzdWNo
IGFzIHBlcmlwaGVyYWwgZHJpdmVycyB0aGVuIGtlZXAKPiB0aW1pbmdzIGNvbmZpZ3VyZWQgZm9y
IHRoZSBvbGQgcmF0ZSB3aGlsZSB0aGUgY2xvY2sgcnVucyBhdCB0aGUgbmV3IG9uZS4KPgo+PiBA
QCAtMjYyOSw3ICsyNjY3LDE0IEBAIHN0YXRpYyBpbnQgY2xrX2NvcmVfc2V0X3JhdGVfbm9sb2Nr
KHN0cnVjdCBjbGtfY29yZSAqY29yZSwKPj4gIAl9Cj4+ICAKPj4gIAkvKiBjaGFuZ2UgdGhlIHJh
dGVzICovCj4+IC0JY2xrX2NoYW5nZV9yYXRlKHRvcCk7Cj4+ICsJcmV0ID0gY2xrX2NoYW5nZV9y
YXRlKHRvcCk7Cj4+ICsKPj4gKwkvKgo+PiArCSAqIEEgY2xvY2sgdGhhdCByZWZ1c2VkIHRvIG1v
dmUgc2l0cyBiZWxvdyBhIHBhcmVudCB0aGlzIGNoYW5nZSBtYXkKPj4gKwkgKiBoYXZlIHJlcHJv
Z3JhbW1lZCwgc28gaXRzIHJhdGUgaXMgbm90IHRoZSBvbmUgY2FjaGVkIGFueW1vcmUuCj4+ICsJ
ICovCj4+ICsJaWYgKHJldCkKPj4gKwkJX19jbGtfcmVjYWxjX3JhdGVzKHRvcCwgZmFsc2UsIDAp
Owo+PiAgCj4+ICBlcnI6Cj4+ICAJY2xrX3BtX3J1bnRpbWVfcHV0KGNvcmUpOwo+Cj4gW1NldmVy
aXR5OiBNZWRpdW1dCj4gRG9lcyBfX2Nsa19yZWNhbGNfcmF0ZXMoKSBjb3JydXB0IGNhY2hlZCBy
YXRlcyB3aGVuIGNsa19jaGFuZ2VfcmF0ZSgpCj4gZmFpbHMgaW4gY2xrX3BtX3J1bnRpbWVfZ2V0
KCk/Cj4KPiBJbnNpZGUgX19jbGtfcmVjYWxjX3JhdGVzKCksIGNsa19yZWNhbGMoKSBmYWxscyBi
YWNrIHRvIHBhcmVudF9yYXRlIChvciAwCj4gZm9yIGEgcm9vdCBjbG9jaykgaWYgcnVudGltZSBQ
TSByZXN1bWUgZmFpbHM6Cj4KPiBkcml2ZXJzL2Nsay9jbGsuYzpjbGtfcmVjYWxjKCkgewo+IAl1
bnNpZ25lZCBsb25nIHJhdGUgPSBwYXJlbnRfcmF0ZTsKPgo+IAlpZiAoY29yZS0+b3BzLT5yZWNh
bGNfcmF0ZSAmJiAhY2xrX3BtX3J1bnRpbWVfZ2V0KGNvcmUpKSB7Cj4gCQlyYXRlID0gY29yZS0+
b3BzLT5yZWNhbGNfcmF0ZShjb3JlLT5odywgcGFyZW50X3JhdGUpOwo+IAkJY2xrX3BtX3J1bnRp
bWVfcHV0KGNvcmUpOwo+IAl9Cj4gCXJldHVybiByYXRlOwo+IH0KPgo+IFdoZW4gYSBydW50aW1l
LVBNLWJhY2tlZCBjbG9jayBmYWlscyBjbGtfcG1fcnVudGltZV9nZXQoKSBpbgo+IGNsa19jaGFu
Z2VfcmF0ZSgpLCBjbGtfcmVjYWxjKCkgZmFpbHMgdGhlIHNhbWUgY2hlY2ssIHNraXBzIHJlY2Fs
Y19yYXRlKCksCj4gYW5kIG92ZXJ3cml0ZXMgY29yZS0+cmF0ZSB3aXRoIHJhdyBwYXJlbnRfcmF0
ZSBvciAwLCBwcm9wYWdhdGluZyB0aGF0IGJvZ3VzCj4gcmF0ZSB0byBhbGwgZGVzY2VuZGFudHMu
Cj4KPiAtLSAKPiBTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0
Y2hzZXQvMjAyNjEyMTgtY2xrLWNjZi1yYW5nZS1maXh1cHMtdjEtMC0zYzUxNWEwNGE3ZjRAYmF5
bGlicmUuY29tP3BhcnQ9NAo+Cj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KPiBsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdAo+IGxpbnV4LWFtbG9naWNA
bGlzdHMuaW5mcmFkZWFkLm9yZwo+IGh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vbGludXgtYW1sb2dpYwoKLS0gCkplcm9tZQoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGlu
dXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
