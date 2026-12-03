Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1D54606A32C
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 20:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d2Nhz5mD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZ/ODneL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Lo+8a35jwI7zUvhvfyMcOR8n0LPkZ1E6cm8AG/tc+4Q=; b=d2Nhz5mDrkofXAAB3NCYMi6Q8s
	Rm8TUQU89OVAtwPPfmjr7McboqXkp0PaxvScY85/aEeEtXBp6ZYAmD7BgjInK75gdcGTpoyAny+8K
	ftIxQkvYnsMGArQKg6+0kL58Tj6xVgYs17mT0OL8DNdcvoco/b4iIkwF3lCdkEAkjoRu5iXT4j2y6
	usSTbessvraxQuWRjg8C3cDWuDOhHKlM4r0sPqD4RP74UuQ89T7pVeWGyArS2U7rpHobfKNqYvyDi
	AIQSW2z9GZW+BbQuQK1agEfXHPn/7dc4Svc1KC/30RQf1LgoGsSGKuhDid6UDFG1ulXGJYd6GWc8G
	oMYd+RpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZDJ6-0000000Fvcx-0eNj;
	Thu, 03 Dec 2026 20:21:32 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZDJ4-0000000Fvcr-29No
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 20:21:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2865F600FA;
	Thu,  3 Dec 2026 20:21:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A72B01F000C2;
	Thu,  3 Dec 2026 20:21:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796329288;
	bh=wV8a3Li0foZPmQRWWivkCfQzizkFsCalUpvVZnja0RA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JZ/ODneLr3xpAYIKc2SLwgqzNaNEi06oDyRrR9IMLHAPJKN6zyMqE2WsnQCq/KJB+
	 naiivowiklqrEvAsic2lfqwKAC7cAqFmRfSm2MHP1s82ig/FCRzg1LaeGmBah00HCs
	 EN1CLwk6nHBgoxttypt7JUUCY3Qu4peC/DKo89YfbIFTEHq5M+VDf41/byJTgpi/4b
	 54hfvp6arz8uSKEl4ak2Bk6NT7G3kzevW/9YLxTbVw2DbHIrzncRn4q7HSeGUJrdER
	 gu8HnxNGrxtNnKKEjMp+U35BXI5ngha3pAwcGbhJVe/8BXJYuNWObqJhk+Q/Yqkg7j
	 cG6Yz7NfbjUGg==
Message-ID: <sashiko-outbox-248621@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/9] drm/meson: keep RGB scanout state per OSD
To: "Guillaume La Roque" <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261203-meson-g12a-osd2-v3-3-2cf76729b5d5@baylibre.com>
References: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
 <20261203-meson-g12a-osd2-v3-3-2cf76729b5d5@baylibre.com>
Date: Thu, 03 Dec 2026 20:21:28 +0000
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gZHJtL21lc29uOiB1bnZh
bGlkYXRlZCBmYi0+b2Zmc2V0c1swXSBhbGlnbm1lbnQgZm9yIE9TRDEKICBjYW52YXMgYW5kIEdY
TSBBRkJDCi0tCgpjb21taXQgM2IwNzA3ODJmOGViZWU1NzcwMDZlZDU4OWRlMjRiOGY3MGYwYzRj
YwpBdXRob3I6IEd1aWxsYXVtZSBMYSBSb3F1ZSA8Z2xhcm9xdWVAYmF5bGlicmUuY29tPgoKZHJt
L21lc29uOiBrZWVwIFJHQiBzY2Fub3V0IHN0YXRlIHBlciBPU0QKClRoaXMgY29tbWl0IGdyb3Vw
cyB0aGUgT1NEIHJlZ2lzdGVyIGNhY2hlIGFuZCBmcmFtZWJ1ZmZlciBwYXJhbWV0ZXJzIGludG8g
YQpwZXItcGxhbmUgc3RydWN0IG1lc29uX29zZF9zdGF0ZSBhcnJheSB3aGlsZSBrZWVwaW5nIHRo
ZSBwcmltYXJ5IHNjYWxlciBhbmQKQUZCQyBjb250cm9scyBzZXBhcmF0ZS4KCj4gZGlmZiAtLWdp
dCBhL2RyaXZlcnMvZ3B1L2RybS9tZXNvbi9tZXNvbl9wbGFuZS5jIGIvZHJpdmVycy9ncHUvZHJt
L21lc29uL21lc29uX3BsYW5lLmMKPiBpbmRleCAwNTA2ZTI5YjZlZjNiLi4xNjk4YWFlY2VlODhi
IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9tZXNvbi9tZXNvbl9wbGFuZS5jCj4gKysr
IGIvZHJpdmVycy9ncHUvZHJtL21lc29uL21lc29uX3BsYW5lLmMKClsgLi4uIF0KCj4gQEAgLTM2
OCwxOSArMzY5LDE2IEBAIHN0YXRpYyB2b2lkIG1lc29uX3BsYW5lX2F0b21pY191cGRhdGUoc3Ry
dWN0IGRybV9wbGFuZSAqcGxhbmUsCj4gIAkJaWYgKG5ld19zdGF0ZS0+Y3J0Yy0+bW9kZS5mbGFn
cyAmIERSTV9NT0RFX0ZMQUdfSU5URVJMQUNFKQo+ICAJCQlkc3RfaCAvPSAyOwo+ICAKPiAtCQlw
cml2LT52aXUub3NkX2JsZW5kX2RpbjBfc2NvcGVfaCA9ICgoZGVzdC54MiAtIDEpIDw8IDE2KSB8
IGRlc3QueDE7Cj4gLQkJcHJpdi0+dml1Lm9zZF9ibGVuZF9kaW4wX3Njb3BlX3YgPSAoKGRlc3Qu
eTIgLSAxKSA8PCAxNikgfCBkZXN0LnkxOwo+IC0JCXByaXYtPnZpdS5vc2JfYmxlbmQwX3NpemUg
PSBkc3RfaCA8PCAxNiB8IGRzdF93Owo+IC0JCXByaXYtPnZpdS5vc2JfYmxlbmQxX3NpemUgPSBk
c3RfaCA8PCAxNiB8IGRzdF93Owo+ICsJCW9zZC0+YmxlbmRfc2l6ZSA9IGRzdF9oIDw8IDE2IHwg
ZHN0X3c7Cj4gIAl9Cj4gIAo+ICAJLyogVXBkYXRlIENhbnZhcyB3aXRoIGJ1ZmZlciBhZGRyZXNz
ICovCj4gIAlnZW0gPSBkcm1fZmJfZG1hX2dldF9nZW1fb2JqKGZiLCAwKTsKPiAgCj4gLQlwcml2
LT52aXUub3NkMV9hZGRyID0gZ2VtLT5kbWFfYWRkciArIGZiLT5vZmZzZXRzWzBdOwo+IC0JcHJp
di0+dml1Lm9zZDFfc3RyaWRlID0gZmItPnBpdGNoZXNbMF07Cj4gLQlwcml2LT52aXUub3NkMV9o
ZWlnaHQgPSBmYi0+aGVpZ2h0Owo+IC0JcHJpdi0+dml1Lm9zZDFfd2lkdGggPSBmYi0+d2lkdGg7
Cj4gKwlvc2QtPmFkZHIgPSBnZW0tPmRtYV9hZGRyICsgZmItPm9mZnNldHNbMF07Cj4gKwlvc2Qt
PnN0cmlkZSA9IGZiLT5waXRjaGVzWzBdOwo+ICsJb3NkLT5oZWlnaHQgPSBmYi0+aGVpZ2h0Owo+
ICsJb3NkLT53aWR0aCA9IGZiLT53aWR0aDsKCltTZXZlcml0eTogTWVkaXVtXQpEb2VzIG1lc29u
X3BsYW5lX2F0b21pY19jaGVjaygpIHZhbGlkYXRlIGZiLT5vZmZzZXRzWzBdIGFsaWdubWVudCBi
ZWZvcmUKb3NkLT5hZGRyIGlzIHByb2dyYW1tZWQ/Cgpkcm1fZ2VtX2ZiX2NyZWF0ZSgpIGNoZWNr
cyBidWZmZXIgc2l6ZSBidXQgbm90IGZiLT5vZmZzZXRzWzBdIGFsaWdubWVudC4gIEZvcgpsaW5l
YXIgc2Nhbm91dCwgbWVzb25fY2FudmFzX2NvbmZpZygpIHJvdW5kcyBhZGRyIHVwIHRvIGFuIDgt
Ynl0ZSBib3VuZGFyeQp2aWEgKChhZGRyICsgNykgPj4gMyksIHNoaWZ0aW5nIHNjYW5vdXQgYW5k
IGFsbG93aW5nIGNhbnZhcyBETUEgdG8gcmVhZCB1cCB0bwo4IGJ5dGVzIHBhc3QgdGhlIGVuZCBv
ZiBhIHRpZ2h0bHkgc2l6ZWQgYnVmZmVyLgoKRm9yIEdYTSBBRkJDLCBtZXNvbl9neG1fYWZiY2Rf
c2V0dXAoKSBzaGlmdHMgcHJpdi0+dml1Lm9zZFswXS5hZGRyIHJpZ2h0IGJ5IDQKYml0cywgc2ls
ZW50bHkgZHJvcHBpbmcgdGhlIGxvdyA0IGJpdHMgb2YgYSBub24tMTYtYnl0ZS1hbGlnbmVkIGFk
ZHJlc3MgYW5kCnBvaW50aW5nIHRoZSBkZWNvZGVyIGF0IHRoZSB3cm9uZyBoZWFkZXIuCgotLSAK
U2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYx
MjAzLW1lc29uLWcxMmEtb3NkMi12My0wLTJjZjc2NzI5YjVkNUBiYXlsaWJyZS5jb20/cGFydD0z
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1h
bWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0
cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
