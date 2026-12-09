Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A935606A32F
	for <linux-amlogic@archiver.kernel.org>; Wed,  9 Dec 2026 16:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W6EKbl5p;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=msXQ94Uf;
	dkim=fail reason="signature verification failed" header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6oZ7xSAn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/SOqDs7ytUjt+atl6CmXwi59MaegSmKJcXH2UuHOaso=; b=W6EKbl5psXImV3bxJ51ORxH5fW
	nlsWW7lz+DoubAki+qQC3HPikTjbpSZAQ0E5h/zZMJCi86PubWMcvdPeyR9MnURyMv3/GHKzfxFrC
	lhD1J1J+genFpocIeAD5Nek4VNkyeGcrfKVEH9Fqopv0XwVWMavxbOWI3fr7w0kCGtTKuvbVjavnF
	RjSdzX7BsPFJI1DlDNOqH56XOjqLkE1kj+Z8spV2njxAB7EUqfAGbAbwWb5nnLDrf9dWW9e516UfY
	sRoMYwQdygZGF70H/wAYdpN/OT15xD6jFnAyVZKVA12D4Y5VQ1Cp89DZXKYFagqc+hMqQs8yn+z3r
	SndlM/YA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKGY-0000000CadP-0PgN;
	Wed, 09 Dec 2026 16:11:38 +0000
Received: from galois.linutronix.de ([193.142.43.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKGU-0000000CabK-1gY0;
	Wed, 09 Dec 2026 16:11:36 +0000
Date: Wed, 9 Dec 2026 17:11:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796832691;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3LmOy+CAFhLe1uDd5r3pTqEu9S84s8yriyJqgr/8zX4=;
	b=msXQ94UfaF1nMFjMZp5ac9CvRePVHtoS5HFi7IrsXcgYPIaemlr7lWuT0ng7XJEh+kBZxQ
	Cb5I0Qm8WosX2Q9x5QCCNz999+9yMwOJomoCH3Ok9MfloTZ71Lx5HoZOqlhCfC6smhukqr
	AtFgDeUKDPWO3vW7ZDIhy8eh1LVnT9xWLED/b3Z8HRE8pvHVlvPaLVi4AYiD+tXSFfjemD
	SR4xtNMUuzhLqrjUze7iM00Ffsdzl2CJjz3lP4ZhHwZSi30964+t7bgrwg5R7y/FYAQhxF
	kNnCT0wYnIzJTXzk+ezVwYaQGyQXMAysNvsMnyOswPQTkJ1RuqGzH5qexkbAhg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796832691;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3LmOy+CAFhLe1uDd5r3pTqEu9S84s8yriyJqgr/8zX4=;
	b=6oZ7xSAn9GmE4AvFvzmy/l4UzfhNO9y389zSf6F3QE+xyIC+xOvsAoMGv9NGVUS4/qvaZm
	xgHsTIQ6yew7+8AA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Xin Yin <yinxin_1989@aliyun.com>, linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH] mmc: meson-mx-sdhc: use raw spinlock for the regmap
Message-ID: <20261209161130.Qz2Vnt0p@linutronix.de>
References: <20261209034654.237594-1-shanshanzhang711@gmail.com>
 <20261209081634.ZQ9pFasM@linutronix.de>
 <20261209105152.260987-1-shanshanzhang711@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209105152.260987-1-shanshanzhang711@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_081134_588221_1532BE2A 
X-CRM114-Status: GOOD (  15.72  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjAyNi0xMi0wOSAxODo1MTo1MiBbKzA4MDBdLCBTaGFuU2hhblpoYW5nIHdyb3RlOgo+IEhp
IFNlYmFzdGlhbiwKSGksCgo+IFRoYW5rcyBmb3IgdGhlIHJldmlldy4KPiAKPiBPbiBXZWQsIERl
YyAwOSwgMjAyNiBhdCAwOToxNjozNEFNICswMTAwLCBTZWJhc3RpYW4gQW5kcnplaiBTaWV3aW9y
IHdyb3RlOgo+ID4gSG93ZXZlciwgdGhpcyBoYXMgYmVlbiBsaWtlIHRoaXMgc2luY2UgZGF5IDEu
IEkgZG9uJ3QgdW5kZXJzdGFuZCB3aHkKPiA+IHRoaXMgaXMgc3BsaXQgaW50byB0d28gaGFuZGxl
cnMuIENvdWxkbid0IHRoaXMgYmUganVzdCBvbmU/Cj4gCj4gVGhlIHByaW1hcnkgaGFuZGxlciBv
bmx5IHJlYWRzIElDVEwvSVNUQSB0byBpZGVudGlmeSB0aGUgaW50ZXJydXB0IGFuZAo+IHdha2Ug
dGhlIHRocmVhZC4gVGhlIHRocmVhZGVkIGhhbmRsZXIgdGhlbiBkb2VzIHRoZSBzbG93IGNvbXBs
ZXRpb24KPiB3b3JrOiBtZXNvbl9teF9zZGhjX3dhaXRfY21kX3JlYWR5KCkgcG9sbHMgd2l0aCBh
IHNsZWVwIGludGVydmFsLAo+IG1lc29uX214X3NkaGNfcmVzZXQoKSB1c2VzIHVzbGVlcF9yYW5n
ZSgpLCBhbmQgdGhlIGRyaXZlciBhbHNvIHVubWFwcwo+IERNQSBiZWZvcmUgY2FsbGluZyBtbWNf
cmVxdWVzdF9kb25lKCkuCj4gCj4gVGhlIElSUSBpcyBub3QgcmVxdWVzdGVkIHdpdGggSVJRRl9T
SEFSRUQsIHNvIEkgYWdyZWUgdGhhdCB0aGUKPiBJQ1RML0lTVEEgZGVjb2RpbmcgY291bGQgbW92
ZSBpbnRvIHRoZSB0aHJlYWRlZCBoYW5kbGVyIGFuZCB0aGUgcHJpbWFyeQo+IGhhbmRsZXIgY291
bGQgYmUgTlVMTC4gSSBrZXB0IHRoaXMgcGF0Y2ggYXMgdGhlIG1pbmltYWwgUFJFRU1QVF9SVCBm
aXgKPiB0byBhdm9pZCBjaGFuZ2luZyB0aGUgaW50ZXJydXB0IGNvbXBsZXRpb24gbW9kZWwuIEkg
Y2FuIHBvc3QgYSBzZXBhcmF0ZQo+IGZvbGxvd3VwIGZvciB0aGF0IGlmIHlvdSBwcmVmZXIuCgoi
cHJlZmVyIi4gSSBkb24ndCBzZWUgdGhlIHBvaW50IG9mIGhhdmluZyB0d28gc2VwYXJhdGUgaGFu
ZGxlcnMuIFRoZXJlCmlzIG5vIGFkdmFudGFnZS4gSWYgeW91IG1lcmdlIGJvdGggaW50byB0aGUg
dGhyZWFkZWQgaGFuZGxlciB0aGF0IHlvdQpjb3VsZCBoYXZpbmcgdGhlIHVzZV9yYXcgdGhpbmd5
IGJ1dCBpbiB0aGlzIGNhc2UgaXQgaXMgbm90IGh1cnRmdWwuCgpVc3VhbGx5IHRoZSBwcmltYXJ5
IGhhbmRsZXIgZG9lcyBoYW5kbGVyIGRpc2FibGVzIHRoZSBpbnRlcnJ1cHRzIHNvdXJjZQpzbyB0
aGF0IHRoZSB0aHJlYWRlZCBoYW5kbGVyIGNhbiBydW4uIEhlcmUgd2UgaGF2ZSBJUlFGX09ORVNI
T1Qgc2/igKYKCj4gQmVzdCByZWdhcmRzLAo+IFNoYW5TaGFuWmhhbmcKClNlYmFzdGlhbgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dp
YyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
