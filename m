Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81B6D606A681
	for <linux-amlogic@archiver.kernel.org>; Thu, 10 Dec 2026 12:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QmyWnP8A;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrhEkqst
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e1WQQ0st/6aD/tLy3F7oIv30fCWbAsUd5Nl0EKdyy50=; b=QmyWnP8AcDHRN6JWNJHh+xaYkm
	N5D6KTs7hFVTi65Y01Wom8VQmsIRX59+ejXIPJ3HLXYSPX72wGuOdoDQkIajLd4auqsBvfowBgJdQ
	H9zW8mvHp7CeY6gcFLiD8lFR8DERUJK94lAognftmfmTuxLiUpv3c67HfZ9ydVMdrddIAZmw/hhXz
	8RcSxfjUVxQatXWK1pQJyi2Oc3eU64LWCTs/IDm5DV2ZNiNzlLZCGNjJpAdMXZw4UB3mNSwPYK76r
	6iQyGwCywRedAysi1cxmBhVa2v4CEqvooSDOKHr2WxaZhJRNXEgMGufnMWqyHf5ORtcxpbxoFc0Sg
	f/NiiP/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcoq-0000000Eu7F-47Za;
	Thu, 10 Dec 2026 12:00:17 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcoo-0000000Eu76-3TSH
	for linux-amlogic@lists.infradead.org;
	Thu, 10 Dec 2026 12:00:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 51E4743663;
	Thu, 10 Dec 2026 12:00:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC5471F00A06;
	Thu, 10 Dec 2026 12:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904014;
	bh=UHCdB29zbCJbO2g12KM1q8FcTFNkwRkkC4scU1e6+3g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TrhEkqstqw9Jwry124RQ107wCsVEFLSdgEWMVUNHSDXw1XYx8iglY9hSRO9BAFw31
	 c9+9ca8cnMc7sAR03tEfo1lFNyCQ/hWiPpkfU0qIcUlM5TC4t0aGr7nMDt7cK4DPLJ
	 ddrXJxSO3zSstfZ8Y2sWfsDuLL5ICcnDzVWspUPcPyQ8SLibrvjgnWDN+NkQFOnQJD
	 fEJLWZZG/+VNsgLAL0PNCUNt+jDgR290kT7J39cvXER/XUOgFfLFeAQciyu9Lr+A7f
	 KyWEUvHi45+GDcjbySVHVp4eX6ClTJN1hbufpnn+1nn/0w70+zFa1Dogz/d0CKhFTZ
	 KogSR2nKe/LLQ==
Message-ID: <sashiko-outbox-260967@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 13/14] clk: meson: t7: Model the PLL pre-divider
 as a divider clock
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261210-meson_refactor_n-v4-13-c9c808b4a7ad@amlogic.com>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-13-c9c808b4a7ad@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 12:00:13 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gY2xrOiBtZXNvbjogdDc6
IHN0YWxlIDAgSHogcmF0ZSBvbiB0N19wY2llX3ByZWRpdiB3aXRob3V0CiAgQ0xLX0dFVF9SQVRF
X05PQ0FDSEUKLS0KCmNvbW1pdCA0NzUzODVlZmI3NTljN2MwYTgyMzQ0YWE5ODIwMWVhNDAzYjVl
Y2NkCkF1dGhvcjogSmlhbiBIdSA8amlhbi5odUBhbWxvZ2ljLmNvbT4KCmNsazogbWVzb246IHQ3
OiBNb2RlbCB0aGUgUExMIHByZS1kaXZpZGVyIGFzIGEgZGl2aWRlciBjbG9jawoKVGhpcyBjb21t
aXQgcmVwbGFjZXMgdGhlIFBMTCBuIHByZS1kaXZpZGVyIHBhcmFtZXRlciBvbiBBbWxvZ2ljIFQ3
IFBMTHMKd2l0aCBzdGFuZGFsb25lIGRpdmlkZXIgY2xvY2tzIGFuZCBtYWtlcyBlYWNoIHByZS1k
aXZpZGVyIHRoZSBwYXJlbnQgb2YKaXRzIFBMTCBEQ08uCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJz
L2Nsay9tZXNvbi90Ny1wbGwuYyBiL2RyaXZlcnMvY2xrL21lc29uL3Q3LXBsbC5jCj4gaW5kZXgg
MGE2MjJmNDVmYTM2OC4uYWM2YTNjMDM0MDQ4OCAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL2Nsay9t
ZXNvbi90Ny1wbGwuYwo+ICsrKyBiL2RyaXZlcnMvY2xrL21lc29uL3Q3LXBsbC5jCgpbIC4uLiBd
Cgo+IEBAIC0yOTIsNiArMzQwLDI0IEBAIHN0YXRpYyBzdHJ1Y3QgY2xrX3JlZ21hcCB0N19oaWZp
X3BsbCA9IHsKPiAgCX0sCj4gIH07Cj4gIAo+ICtzdGF0aWMgc3RydWN0IGNsa19yZWdtYXAgdDdf
cGNpZV9wcmVkaXYgPSB7Cj4gKwkuZGF0YSA9ICYoc3RydWN0IGNsa19yZWdtYXBfZGl2X2RhdGEp
ewo+ICsJCS5vZmZzZXQgPSBQQ0lFUExMX0NUUkwwLAo+ICsJCS5zaGlmdAk9IDEwLAo+ICsJCS53
aWR0aAk9IDUsCj4gKwkJLnRhYmxlCT0gdDdfcGxsX3ByZWRpdl9kaXZfdGFibGUsCj4gKwkJLmZs
YWdzCT0gQ0xLX0RJVklERVJfSU5WQUxJRF9aRVJPLAo+ICsJfSwKPiArCS5ody5pbml0ID0gJihz
dHJ1Y3QgY2xrX2luaXRfZGF0YSkgewo+ICsJCS5uYW1lID0gInBjaWVfcHJlZGl2IiwKPiArCQku
b3BzID0gJmNsa19yZWdtYXBfZGl2aWRlcl9vcHMsCj4gKwkJLnBhcmVudF9kYXRhID0gJihjb25z
dCBzdHJ1Y3QgY2xrX3BhcmVudF9kYXRhKSB7Cj4gKwkJCS5md19uYW1lID0gImluMCIsCj4gKwkJ
fSwKPiArCQkubnVtX3BhcmVudHMgPSAxLAo+ICsJfSwKPiArfTsKPiArCj4gIC8qCj4gICAqIFRo
ZSBUNyBQQ0lFIFBMTCBpcyBmaW5lZCB0dW5lZCB0byBkZWxpdmVyIGEgdmVyeSBwcmVjaXNlCj4g
ICAqIDEwME1IeiByZWZlcmVuY2UgY2xvY2sgZm9yIHRoZSBQQ0llIEFuYWxvZyBQSFksIGFuZCB0
aHVzIHJlcXVpcmVzCgpbIC4uLiBdCgo+IEBAIC0zNDUsMTAgKzQwNiwxMSBAQCBzdGF0aWMgc3Ry
dWN0IGNsa19yZWdtYXAgdDdfcGNpZV9wbGxfZGNvID0gewo+ICAJLmh3LmluaXQgPSAmKHN0cnVj
dCBjbGtfaW5pdF9kYXRhKXsKPiAgCQkubmFtZSA9ICJwY2llX3BsbF9kY28iLAo+ICAJCS5vcHMg
PSAmbWVzb25fY2xrX3BjaWVfcGxsX29wcywKPiAtCQkucGFyZW50X2RhdGEgPSAmKGNvbnN0IHN0
cnVjdCBjbGtfcGFyZW50X2RhdGEpIHsKPiAtCQkJLmZ3X25hbWUgPSAiaW4wIiwKPiArCQkucGFy
ZW50X2h3cyA9IChjb25zdCBzdHJ1Y3QgY2xrX2h3ICpbXSkgewo+ICsJCQkmdDdfcGNpZV9wcmVk
aXYuaHcKPiAgCQl9LAo+ICAJCS5udW1fcGFyZW50cyA9IDEsCj4gKwkJLmZsYWdzID0gQ0xLX1NF
VF9SQVRFX1BBUkVOVCwKPiAgCX0sCj4gIH07CgpbU2V2ZXJpdHk6IE1lZGl1bV0KQ2FuIHQ3X3Bj
aWVfcHJlZGl2IHN0YXkgc3R1Y2sgYXQgYSBjYWNoZWQgcmF0ZSBvZiAwIEh6IGFmdGVyIHRoZSBQ
Q0llIFBMTAppcyBlbmFibGVkPwoKdDdfcGNpZV9wbGxfZGNvIHVzZXMgbWVzb25fY2xrX3BjaWVf
cGxsX29wcywgd2hpY2ggcnVucyBtZXNvbl9jbGtfcGxsX2luaXQoKQpvbmx5IG9uIGVuYWJsZSBy
YXRoZXIgdGhhbiBhdCBwcm9iZSB0aW1lLiAgSWYgUENJRVBMTF9DVFJMMCBiaXRzIFsxNDoxMF0K
c3RhcnQgYXQgdGhlaXIgcmVzZXQgdmFsdWUgb2YgMCwgQ0xLX0RJVklERVJfSU5WQUxJRF9aRVJP
IG1ha2VzCnQ3X3BjaWVfcHJlZGl2IGNhY2hlIGEgMCBIeiByYXRlIGF0IHByb2JlLgoKV2hlbiBt
ZXNvbl9jbGtfcGNpZV9wbGxfZW5hYmxlKCkgbGF0ZXIgd3JpdGVzIHQ3X3BjaWVfcGxsX2luaXRf
cmVncwooc2V0dGluZyBQQ0lFUExMX0NUUkwwIHRvIDB4MTQwYzA0YzgpIGRpcmVjdGx5IHRvIGhh
cmR3YXJlLCBjYWNoZWQgcmF0ZXMKYXJlIG5vdCByZWZyZXNoZWQuICBXaXRob3V0IENMS19HRVRf
UkFURV9OT0NBQ0hFIG9uIHQ3X3BjaWVfcHJlZGl2LCBpdHMKcmF0ZSBzdGF5cyAwIEh6IGFuZCB0
N19wY2llX3BsbF9kY28gYW5kIGl0cyBjaGlsZHJlbiByZWNhbGN1bGF0ZSB0byAwIEh6LgoKSW4g
YWRkaXRpb24sIENMS19TRVRfUkFURV9QQVJFTlQgb24gdDdfcGNpZV9wbGxfZGNvIGhhcyBubyBl
ZmZlY3QgYmVjYXVzZQptZXNvbl9jbGtfcGNpZV9wbGxfb3BzIGRlZmluZXMgbm8gLnNldF9yYXRl
IGNhbGxiYWNrIGFuZCB0N19wY2llX3BsbF9kY28KaGFzIG5laXRoZXIgLnJhbmdlIG5vciAudGFi
bGUuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNo
c2V0LzIwMjYxMjEwLW1lc29uX3JlZmFjdG9yX24tdjQtMC1jOWM4MDhiNGE3YWRAYW1sb2dpYy5j
b20/cGFydD0xMwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRl
YWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgt
YW1sb2dpYwo=
