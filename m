Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53576606A31D
	for <linux-amlogic@archiver.kernel.org>; Wed, 16 Dec 2026 11:22:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mVZU3fow;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0XHdSza
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WyCBJfH9POKk9wCurCFYr7qdup0noGsoqR5pBD3TJGI=; b=mVZU3fownQSSRGC5rz1w9rSpsQ
	etrXLwCmflDAAx3gGfWO5g5jjp+B0k5R1ON9Tlf68DEqNL7H4Jm3HNb5igEQpb9sFKeBZvMjNlLHa
	apBV8Rp5X3EpVejB2CWX+EpN0qeh1r+S3Tf3eLY/s171ERsySvfsDwiGAXd0T4I30dlgRvYBUU6jH
	sVjNTOgDH0J6jE0VjUk76h9w9e4jqCZK+LdVm39N+JY4tOeybdPzuItHrblRjwgybUgG3N9MxFXDR
	Bvd0dK9U6/SdsvIx3TYGUd4xfVZDQm/5Jy0kFubr0EbUHmQg90Y0BdsBmxRLvsKzcylfditflXDwX
	7i4KVVnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdn5f-0000000DYJ0-0yhv;
	Wed, 16 Dec 2026 11:22:35 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdn5e-0000000DYIu-0j2g
	for linux-amlogic@lists.infradead.org;
	Wed, 16 Dec 2026 11:22:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9C77E60DFF;
	Wed, 16 Dec 2026 11:22:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12E1C1F00936;
	Wed, 16 Dec 2026 11:22:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420153;
	bh=8/RRR5+VsXQSisdCJxFhFUW3idZ8NwUnkit4k5/YbAk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H0XHdSzazXo8J0HVHX1wrpTMhm7CsTB26745TilKhiaqiJkj7Ust/Smo3C17qcNJG
	 etrUJ4Yt4OsqInZpBrPu0I4J3skgRnaFjoihMeCiRieJQ7Gz1UgO8lWb43u9ZKEqVw
	 3bX3b9DJoH8+G8Sl0UjZGv94Alw+KD9xH6TvADWkYMM8JHr+ZAZym/yTl6g8n1VfMj
	 407s0YzWuR40l9NeUn4Gkgt4wSU33sntjanQ+bURxRhKqnsVu14tiJu/jgc0rXjXqR
	 sTTxg7AXm85jmChXk+/u1sH0zEXEtATExmIwJ54hI14+BXVNVfCjYOrEfDrR1aBCsA
	 TRAO+P3MJAnvA==
Message-ID: <sashiko-outbox-272884@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/7] ASoC: meson: aiu-encoder-i2s: ensure clk divider
 gets disabled in hw_free
To: "Valerio Setti" <vsetti@baylibre.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261216-audin-v6-3-8589dad916ff@baylibre.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
 <20261216-audin-v6-3-8589dad916ff@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 11:22:32 +0000
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gQVNvQzogbWVzb246IG1pc3Np
bmcgRml4ZXMgdHJhaWxlciBmb3IgYWl1X2VuY29kZXJfaTJzX2h3X2ZyZWUoKQogIGJ1ZyBmaXgK
LS0KCmNvbW1pdCA3NzI0ZmViMGNmOWE1YTI3NDgyODhhNThjZWJhNDY1M2QyMTM4ZWVmCkF1dGhv
cjogVmFsZXJpbyBTZXR0aSA8dnNldHRpQGJheWxpYnJlLmNvbT4KCj4gQVNvQzogbWVzb246IGFp
dS1lbmNvZGVyLWkyczogZW5zdXJlIGNsayBkaXZpZGVyIGdldHMgZGlzYWJsZWQgaW4gaHdfZnJl
ZQo+Cj4gQSByZWNlbnQgU2FzaGlrbyByZXZpZXcgWzFdIG9uIHRoaXMgY29kZSByZXZlYWxlZCB0
aGUgZm9sbG93aW5nIHByb2JsZW06Cj4KPiAgIElmIGEgdXNlciBvcGVucyBib3RoIHN0cmVhbXMg
c28gc25kX3NvY19kYWlfYWN0aXZlKGRhaSkgZXZhbHVhdGVzIHRvIDIsCj4gICBhbmQgZXhwbGlj
aXRseSBjYWxscyBTTkRSVl9QQ01fSU9DVExfSFdfRlJFRSBiZWZvcmUgY2xvc2luZyB0aGVtLAo+
ICAgc25kX3NvY19kYWlfYWN0aXZlKGRhaSkgcmVtYWlucyAyLiBUaGlzIHNraXBzIGRpc2FibGlu
ZyB0aGUgY2xvY2sKPiAgIGRpdmlkZXIuCj4gICBXaGVuIHRoZSBzdHJlYW1zIGFyZSBzdWJzZXF1
ZW50bHkgY2xvc2VkLCB0aGUgQUxTQSBjb3JlIHNraXBzIGludm9raW5nCj4gICBod19mcmVlIGFn
YWluIGJlY2F1c2UgdGhlIHN0YXRlIHdhcyBhbHJlYWR5IGNoYW5nZWQgdG8KPiAgIFNORFJWX1BD
TV9TVEFURV9PUEVOLiBUaGlzIHdvdWxkIGxlYXZlIHRoZSBjbG9jayBkaXZpZGVyIHBlcm1hbmVu
dGx5Cj4gICBlbmFibGVkLCBwb3RlbnRpYWxseSBkcmFpbmluZyBiYXR0ZXJ5IG9yIGJsb2NraW5n
IHN5c3RlbSBzdXNwZW5kLgo+Cj4gVGhpcyBjb21taXQgcmVzb2x2ZXMgdGhpcyBwcm9ibGVtIGJ5
IHVzaW5nIHRoZSAnY2xrX2VuYWJsZWQnIGZpZWxkIG9mCj4gJ3N0cnVjdCBneF9zdHJlYW0nLiBJ
biBwYXJ0aWN1bGFyIHdoZW4gJ2h3X2ZyZWUoKScgaXMgY2FsbGVkIG9uIGEgc3RyZWFtCj4gdGhl
IGNvZGUgY2hlY2sgd2hhdCBpcyB0aGUgc3RhdHVzIG9mIHRoZSBvdGhlciBzdHJlYW0gYW5kIHRo
ZW4gb25seSBpZgo+IGJvdGggYXJlIG9mZiB0aGUgY2xvY2sgZGl2aWRlciBpcyBkaXNhYmxlZC4K
Pgo+IFsxXTogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzIwMjYwOTE3MjEyMDE5LjRFQ0U2
MUYwMDg5M0BzbXRwLmtlcm5lbC5vcmcvCj4KPiBSZXZpZXdlZC1ieTogTWFydGluIEJsdW1lbnN0
aW5nbCA8bWFydGluLmJsdW1lbnN0aW5nbEBnb29nbGVtYWlsLmNvbT4KPiBTaWduZWQtb2ZmLWJ5
OiBWYWxlcmlvIFNldHRpIDx2c2V0dGlAYmF5bGlicmUuY29tPgoKW1NldmVyaXR5OiBMb3ddClRo
aXMgZml4ZXMgdGhlIHNuZF9zb2NfZGFpX2FjdGl2ZShkYWkpIDw9IDEgY2hlY2sgaW4KYWl1X2Vu
Y29kZXJfaTJzX2h3X2ZyZWUoKSB0aGF0IGxlYXZlcyB0aGUgSTJTIGNsb2NrIGRpdmlkZXIgZW5h
YmxlZC4gIFNob3VsZAp0aGlzIGluY2x1ZGU6CgogIEZpeGVzOiA5MzM1MTE3YTIyMWEgKCJBU29D
OiBtZXNvbjogYWl1LWVuY29kZXItaTJzOiBwcmVwYXJlIGZvciBtdWx0aXBsZSBzdHJlYW1zIikK
Ci0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQv
MjAyNjEyMTYtYXVkaW4tdjYtMC04NTg5ZGFkOTE2ZmZAYmF5bGlicmUuY29tP3BhcnQ9MwoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dp
YyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
