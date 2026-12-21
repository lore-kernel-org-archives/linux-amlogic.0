Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13212606A33D
	for <linux-amlogic@archiver.kernel.org>; Mon, 21 Dec 2026 09:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DLJMPFV8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KtMZ9AAR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DvKz0J9lkvlemMHVCnxmpMBSZkXpv5jiQkTB5OtEVbI=; b=DLJMPFV8UxzX+U0uAXUs0wPqM1
	qO4g1lStI8F8pkYa+aXGMsN8mg4fdO84Ep0oXyHRsdb7OneY+pq3IZlK6GblFtmLUT/NGtS+mzjI3
	oLuR8LgPooRhMYH7DP91b663j25vvuo0cAx6ruvI4QRjouH8pBVgh/e5JxV66vWsEnTKEwGPABxNp
	POGKJp7cUidb30TWCfINV1BEgyb/Fue+5t2Mva77F+2B11bOVQoko4FSTRUDzyIEIrsbxoPve0nD3
	haQptXFK8mZpbCVxF/+TagFs0tELvRs2efg4zHgTzp+5k30YB8Li3MhYQY8y++HQGDawP7BQKBWcL
	lKGdX9fw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZZ1-00000007aqt-3cbL;
	Mon, 21 Dec 2026 09:20:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZZ1-00000007aqm-0Kv9
	for linux-amlogic@lists.infradead.org;
	Mon, 21 Dec 2026 09:20:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 91C4440186;
	Mon, 21 Dec 2026 09:20:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EB2B1F000D9;
	Mon, 21 Dec 2026 09:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797844814;
	bh=52ulVEd6SDqS9sBZeG99+mx2cPl1T3gpDNWWu8s/nYQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KtMZ9AARa0nteMlpIv2V19Bu/rl6SKs9uxqKkh6M4+cifYvND0Xbzg5wGuHUOamiU
	 8WKFAcVEOfAaSGx7vL5sDxXoTOQYpKtOrFpwRh4qDHVBHn2yj+N+d7VIwR279bRdtT
	 5YXGJVqMFO+4c8IemVooPJHQj6MTIwlbgNrqQX8tTcBGLoQbhD98e+lu7yZ2MZJfT+
	 jZv6iK6bplLMTD3+Fg7GW2L1UNEPVYQ/vb9Xcbz51QGtkcIGUhMKHN/2R2HBG6Xv5p
	 Ao651DuZgeF1AsaHBMx7xBFcHRUqs6lQO5r+TR2REBEU/DClJVrKLJhhidmO/9ZSTz
	 wfIP9Vi1A7sYg==
Message-ID: <sashiko-outbox-281328@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12] arm64: dts: amlogic: Add Amlogic S4 Audio
To: "Jiebing Chen" <jiebing.chen@amlogic.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261221-audio_drvier-v12-1-edd696305f7f@amlogic.com>
References: <20261221-audio_drvier-v12-1-edd696305f7f@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 09:20:13 +0000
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBhcm02NDogZHRzOiBhbWxv
Z2ljOiB1bnN1cHBvcnRlZCBhbWxvZ2ljLHM0LXRvYWNvZGVjIGZhbGxzIGJhY2sKICB0byBnMTJh
Ci0gW01lZGl1bV0gYXJtNjQ6IGR0czogYW1sb2dpYzogd3JvbmcgVERNSU5fTEIgaW5wdXQgbXV4
IGluZGljZXMgaW4KICBhcTIyMiByb3V0aW5nCi0tCgpjb21taXQgNTg2MGM2ZDE0MWI5NDc2MzQ0
MDg3ZDU5ODRmNzQwM2M3NzJiY2RmYgpBdXRob3I6IEppZWJpbmcgQ2hlbiA8amllYmluZy5jaGVu
QGFtbG9naWMuY29tPgoKYXJtNjQ6IGR0czogYW1sb2dpYzogQWRkIEFtbG9naWMgUzQgQXVkaW8K
ClRoaXMgY29tbWl0IGFkZHMgdGhlIGF1ZGlvIGRldmljZSBub2RlcyB0byB0aGUgQW1sb2dpYyBT
NCBTb0MgZGV2aWNldHJlZQphbmQgZW5hYmxlcyB0aGUgYXVkaW8gY2FyZCwgYW5hbG9nIGxpbmUg
b3V0cHV0LCBhbmQgY29heGlhbCBTUERJRiBvdXRwdXQKb24gdGhlIEFRMjIyIGJvYXJkLgoKPiBk
aWZmIC0tZ2l0IGEvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL21lc29uLXM0LXM4MDV4Mi1h
cTIyMi5kdHMgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvbWVzb24tczQtczgwNXgyLWFx
MjIyLmR0cwo+IGluZGV4IDBhM2Y4MWVhMGZiMGEuLjg4MmMzYTdjNWY2MTggMTAwNjQ0Cj4gLS0t
IGEvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL21lc29uLXM0LXM4MDV4Mi1hcTIyMi5kdHMK
PiArKysgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvbWVzb24tczQtczgwNXgyLWFxMjIy
LmR0cwoKWyAuLi4gXQoKPiBAQCAtMTI5LDYgKzE0MCwxNjYgQEAgdmRkY3B1OiByZWd1bGF0b3It
dmRkY3B1IHsKClsgLi4uIF0KCj4gKwkJCQkiVERNSU5fTEIgSU4gMCIsICJURE1fQSBDYXB0dXJl
IiwKPiArCQkJCSJURE1JTl9MQiBJTiAxIiwgIlRETV9CIENhcHR1cmUiLAo+ICsJCQkJIlRETUlO
X0xCIElOIDIiLCAiVERNX0MgQ2FwdHVyZSIsCj4gKwkJCQkiVERNSU5fTEIgSU4gMTIiLCAiVERN
X0EgTG9vcGJhY2siLAo+ICsJCQkJIlRETUlOX0xCIElOIDEzIiwgIlRETV9CIExvb3BiYWNrIiwK
PiArCQkJCSJURE1JTl9MQiBJTiAxNCIsICJURE1fQyBMb29wYmFjayIsCgpbU2V2ZXJpdHk6IE1l
ZGl1bV0KQXJlIHRoZSBURE1JTl9MQiBpbnB1dCBtdXggaW5kaWNlcyBzd2FwcGVkIGhlcmU/ICBU
aGUgdjEyIGNoYW5nZWxvZyBhbmQKb3RoZXIgQW1sb2dpYyBib2FyZHMgKHN1Y2ggYXMgbWVzb24t
ZzEyYS11MjAwLmR0cykgcm91dGUgVERNX0EvQi9DCkxvb3BiYWNrIHRvIFRETUlOX0xCIElOIDAv
MS8yIGFuZCBURE1fQS9CL0MgQ2FwdHVyZSB0byBURE1JTl9MQiBJTiAzLzQvNS4KCkJlY2F1c2Ug
YXhnX3RkbWluX3NlbF9lbnVtIGluIHNvdW5kL3NvYy9tZXNvbi9heGctdGRtaW4uYyBtYXBzIElO
IDAuLjE1CmRpcmVjdGx5IHRvIHRoZSA0LWJpdCBtdXggc2VsZWN0b3IgaW4gVERNSU5fQ1RSTCwg
dGhlc2Ugcm91dGVzIHByb2dyYW0KdGhlIHdyb25nIGhhcmR3YXJlIGlucHV0IGFuZCBicmVhayBU
RE1JTl9MQiBjYXB0dXJlIGFuZCBsb29wYmFjayBzdHJlYW1zLgoKWyAuLi4gXQoKPiBkaWZmIC0t
Z2l0IGEvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL21lc29uLXM0LmR0c2kgYi9hcmNoL2Fy
bTY0L2Jvb3QvZHRzL2FtbG9naWMvbWVzb24tczQuZHRzaQo+IGluZGV4IGRmYzBhMzBhNmU2MWIu
LjI1MmMwMTFhMDAwN2IgMTAwNjQ0Cj4gLS0tIGEvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2lj
L21lc29uLXM0LmR0c2kKPiArKysgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvbWVzb24t
czQuZHRzaQoKWyAuLi4gXQoKPiBAQCAtODYzLDQgKzg3NywzODUgQEAgZW1tYzogbW1jQGZlMDhj
MDAwIHsKClsgLi4uIF0KCj4gKwl0b2Fjb2RlYzogYXVkaW8tY29udHJvbGxlckAzMzA3NDAgewo+
ICsJCWNvbXBhdGlibGUgPSAiYW1sb2dpYyxzNC10b2Fjb2RlYyIsCj4gKwkJCQkgImFtbG9naWMs
ZzEyYS10b2Fjb2RlYyI7Cj4gKwkJcmVnID0gPDB4MCAweDMzMDc0MCAweDAgMHg0PjsKPiArCQlz
b3VuZC1uYW1lLXByZWZpeCA9ICJUT0FDT0RFQyI7Cj4gKwkJI3NvdW5kLWRhaS1jZWxscyA9IDwx
PjsKPiArCQlyZXNldHMgPSA8JmNsa2NfYXVkaW8gQVVEX1JFU0VUX1RPQUNPREVDPjsKPiArCQlz
dGF0dXMgPSAiZGlzYWJsZWQiOwo+ICsJfTsKCltTZXZlcml0eTogSGlnaF0KRG9lcyB0b2Fjb2Rl
YyBzaWxlbnRseSBmYWxsIGJhY2sgdG8gdGhlIGluY29tcGF0aWJsZSBHMTJBIGRyaXZlciBkYXRh
IG9uClM0PwoKZzEyYV90b2Fjb2RlY19vZl9tYXRjaCBpbiBzb3VuZC9zb2MvbWVzb24vZzEyYS10
b2Fjb2RlYy5jIGhhcyBubyBlbnRyeQpmb3IgYW1sb2dpYyxzNC10b2Fjb2RlYywgc28gaXQgYmlu
ZHMgdmlhIGFtbG9naWMsZzEyYS10b2Fjb2RlYyB3aXRoCmcxMmFfdG9hY29kZWNfbWF0Y2hfZGF0
YS4gIFRoYXQgd3JpdGVzIEcxMkEgVE9BQ09ERUNfQ1RSTDAgYml0ZmllbGRzIGFuZApvbWl0cyB0
aGUgUzQgY2xvY2stZW5hYmxlIGJpdHMsIGJyZWFraW5nIGFuYWxvZyBEQUMgcGxheWJhY2sgb24g
QVEyMjIuCgpEb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3Mvc291bmQvYW1sb2dpYyxn
MTJhLXRvYWNvZGVjLnlhbWwgYWxzbwpkb2VzIG5vdCBhbGxvdyBhbWxvZ2ljLHM0LXRvYWNvZGVj
LCBjYXVzaW5nIGR0YnNfY2hlY2sgdG8gZmFpbC4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBo
dHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMjEtYXVkaW9fZHJ2aWVyLXYxMi0x
LWVkZDY5NjMwNWY3ZkBhbWxvZ2ljLmNvbT9wYXJ0PTEKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4
LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
