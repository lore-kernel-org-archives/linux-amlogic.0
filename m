Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1171F60A3814
	for <linux-amlogic@archiver.kernel.org>; Fri, 18 Dec 2026 19:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PhSb/0jI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QjaLkUiw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Umcy9DmthUyrBTUrhVAZ1KRP88MIRPfx3Uvdcb80QtQ=; b=PhSb/0jIspq3xE12Vu5iNf82mO
	4NrhnMq8IHBKHgMi9T8Zwcx5AiPoJ1rjRyXR4xCCrEP7kCKOwKadC2MzxoRpN4POhpBbQtmWG/Eli
	8FfOmxxfNWnlTJJ+kH1obt0mmX6YXmSvpJm6euzcmMqLQAGJHEq3Q0XT9FXFN4N80Kbsp+Nh4qL58
	QtbUz+PogDNoh4UrCJY+eo6q49Tlo1SR/mE/ylCmldsalu1RqaBYwNP94JZ0ArsE0f2yCKq8v2xWZ
	U6kXMUM65Y2Sb1enk5+Nk3ekCB+G3xcw99L5khUwf7D16zRdDZJqFN6lYCSob5zy3iWw+TQl8aAm8
	SrEB0jSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedWO-00000003WWO-3E5e;
	Fri, 18 Dec 2026 19:21:40 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedWN-00000003WVD-27OC
	for linux-amlogic@lists.infradead.org;
	Fri, 18 Dec 2026 19:21:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 45CF743905;
	Fri, 18 Dec 2026 19:21:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02A021F000DB;
	Fri, 18 Dec 2026 19:21:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621699;
	bh=1toWwkZojqhcBsla/E6YWqZiPjvwhaOGJ6eB68/5gws=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QjaLkUiwazpgG8B+rNUNehhyYn2YkGWWGtCzIKELQNF0r1ZT103BdiFlbBUwFnmlW
	 K3H3hQVuDuSBBrsbtKVfX+yLm1qm0XK5ReypBq/CvXVbqiRFwdLL3O8AG3o36BsJHv
	 km7dXLwPJZbXNnrV/ltRQjYNG4PPsBu/X2WTY839q+xAo0Vou2fX2DVRqJC66JMqbP
	 Us1EQXbUsguBO72Fu7sBwBfzgDSZcke9K40WW9+JLjY332vPMIMl/317aik2w/CWXe
	 jGkeInTgbCz7HHVBbLJWtRjEsCrzGZnrVPM6zxeqtL0M5IeZpjMewi5FlsQOWq5W1h
	 /W4CW5Wt5nH+w==
Message-ID: <sashiko-outbox-278502@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/9] clk: use __clk_set_parent() to switch parents in
 clk_change_rate()
To: "Jerome Brunet" <jbrunet@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-3-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-3-3c515a04a7f4@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:21:36 +0000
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGNsazogY2xrX3JlcGFy
ZW50KCkgY29ycnVwdHMgYWN0aXZlCiAgaGxpc3RfZm9yX2VhY2hfZW50cnlfc2FmZSgpIGN1cnNv
cgotIFtNZWRpdW1dIGNsazogY2xrX3JlcGFyZW50KCkgcm9sbGJhY2sgY29ycnVwdHMgY2xrX2No
YW5nZV9yYXRlKCkgaGxpc3QKICB0cmF2ZXJzYWwKLS0KCmNvbW1pdCA0ODVmNmZkNjQxYmQ1ODJj
OGRkYWY0MzQxNDMwNjhhZWViMzExMzY1CkF1dGhvcjogSmVyb21lIEJydW5ldCA8amJydW5ldEBi
YXlsaWJyZS5jb20+CgpjbGs6IHVzZSBfX2Nsa19zZXRfcGFyZW50KCkgdG8gc3dpdGNoIHBhcmVu
dHMgaW4gY2xrX2NoYW5nZV9yYXRlKCkKClRoaXMgY29tbWl0IHJlcGxhY2VzIHRoZSBvcGVuLWNv
ZGVkIHBhcmVudCBzd2l0Y2ggaW4gY2xrX2NoYW5nZV9yYXRlKCkgd2l0aAphIGNhbGwgdG8gX19j
bGtfc2V0X3BhcmVudCgpLCBleHRlbmRpbmcgX19jbGtfc2V0X3BhcmVudCgpIHRvIGNhbGwKc2V0
X3JhdGVfYW5kX3BhcmVudCgpIGR1cmluZyByYXRlIGNoYW5nZXMgc28gdGhhdCBhIHJlZnVzZWQg
c3dpdGNoIHJvbGxzCmJhY2sgdG8gdGhlIG9sZCBwYXJlbnQuCgo+IGRpZmYgLS1naXQgYS9kcml2
ZXJzL2Nsay9jbGsuYyBiL2RyaXZlcnMvY2xrL2Nsay5jCj4gaW5kZXggYzhhYjQ3NzYyMTk0YS4u
MTZjYTUxZWFlNzUwNyAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL2Nsay9jbGsuYwo+ICsrKyBiL2Ry
aXZlcnMvY2xrL2Nsay5jCgpbIC4uLiBdCgo+IEBAIC0yNDk5LDIwICsyNTA5LDEwIEBAIHN0YXRp
YyB2b2lkIGNsa19jaGFuZ2VfcmF0ZShzdHJ1Y3QgY2xrX2NvcmUgKmNvcmUpCj4gIAl9Cj4gIAo+
ICAJaWYgKGNvcmUtPm5ld19wYXJlbnQgJiYgY29yZS0+bmV3X3BhcmVudCAhPSBjb3JlLT5wYXJl
bnQpIHsKPiAtCQlvbGRfcGFyZW50ID0gX19jbGtfc2V0X3BhcmVudF9iZWZvcmUoY29yZSwgY29y
ZS0+bmV3X3BhcmVudCk7Cj4gLQkJdHJhY2VfY2xrX3NldF9wYXJlbnQoY29yZSwgY29yZS0+bmV3
X3BhcmVudCk7Cj4gLQo+IC0JCWlmIChjb3JlLT5vcHMtPnNldF9yYXRlX2FuZF9wYXJlbnQpIHsK
PiArCQlfX2Nsa19zZXRfcGFyZW50KGNvcmUsIGNvcmUtPm5ld19wYXJlbnQsIGNvcmUtPm5ld19w
YXJlbnRfaW5kZXgsCj4gKwkJCQkgdHJ1ZSk7Cj4gKwkJaWYgKGNvcmUtPm9wcy0+c2V0X3JhdGVf
YW5kX3BhcmVudCkKPiAgCQkJc2tpcF9zZXRfcmF0ZSA9IHRydWU7Cj4gLQkJCWNvcmUtPm9wcy0+
c2V0X3JhdGVfYW5kX3BhcmVudChjb3JlLT5odywgY29yZS0+bmV3X3JhdGUsCj4gLQkJCQkJYmVz
dF9wYXJlbnRfcmF0ZSwKPiAtCQkJCQljb3JlLT5uZXdfcGFyZW50X2luZGV4KTsKPiAtCQl9IGVs
c2UgaWYgKGNvcmUtPm9wcy0+c2V0X3BhcmVudCkgewo+IC0JCQljb3JlLT5vcHMtPnNldF9wYXJl
bnQoY29yZS0+aHcsIGNvcmUtPm5ld19wYXJlbnRfaW5kZXgpOwo+IC0JCX0KPiAtCj4gLQkJdHJh
Y2VfY2xrX3NldF9wYXJlbnRfY29tcGxldGUoY29yZSwgY29yZS0+bmV3X3BhcmVudCk7Cj4gLQkJ
X19jbGtfc2V0X3BhcmVudF9hZnRlcihjb3JlLCBjb3JlLT5uZXdfcGFyZW50LCBvbGRfcGFyZW50
KTsKPiAgCX0KPiAgCj4gIAlpZiAoY29yZS0+ZmxhZ3MgJiBDTEtfT1BTX1BBUkVOVF9FTkFCTEUp
CgpbU2V2ZXJpdHk6IE1lZGl1bV0KQ2FuIHRoZSBlcnJvciByb2xsYmFjayBpbiBfX2Nsa19zZXRf
cGFyZW50KCkgY29ycnVwdCBhbiBhY3RpdmUgYW5jZXN0b3IKY2xrX2NoYW5nZV9yYXRlKCkgdHJh
dmVyc2FsIG9mIG9sZF9wYXJlbnQtPmNoaWxkcmVuPwoKY2xrX2NoYW5nZV9yYXRlKCkgd2Fsa3Mg
Y29yZS0+Y2hpbGRyZW4gd2l0aCBobGlzdF9mb3JfZWFjaF9lbnRyeV9zYWZlKCksCndoaWNoIGNh
Y2hlcyB0bXAgPSBjaGlsZC0+Y2hpbGRfbm9kZS5uZXh0IGJlZm9yZSByZWN1cnNpbmcgaW50bwpj
bGtfY2hhbmdlX3JhdGUoY2hpbGQpLiAgVGhpcyBvbmx5IHRvbGVyYXRlcyByZW1vdmluZyBjaGls
ZCBpdHNlbGYsIG5vdAptb3ZpbmcgdG1wLgoKQ29uc2lkZXIgYSBieXBhc3MtbXV4IHRvcG9sb2d5
IHdoZXJlIG9sZF9wYXJlbnQgaXMgYW4gYW5jZXN0b3Igb2YKbmV3X3BhcmVudCBhbmQgY29yZSBm
b2xsb3dzIG5ld19wYXJlbnQgaW4gb2xkX3BhcmVudC0+Y2hpbGRyZW4uICBXaGVuCmNsa19jaGFu
Z2VfcmF0ZShvbGRfcGFyZW50KSB2aXNpdHMgbmV3X3BhcmVudCwgdG1wIHBvaW50cyB0bwpjb3Jl
LT5jaGlsZF9ub2RlIHdoaWxlIHJlY3Vyc2lvbiByZWFjaGVzIGNsa19jaGFuZ2VfcmF0ZShjb3Jl
KS4KCklmIHNldF9wYXJlbnQoKSBvciBzZXRfcmF0ZV9hbmRfcGFyZW50KCkgZmFpbHMsIF9fY2xr
X3NldF9wYXJlbnQoKSBub3cKcm9sbHMgYmFjayB2aWEgY2xrX3JlcGFyZW50KGNvcmUsIG9sZF9w
YXJlbnQpIGFuZCBobGlzdF9hZGRfaGVhZCgpLApvdmVyd3JpdGluZyBjb3JlLT5jaGlsZF9ub2Rl
Lm5leHQgd2l0aCB0aGUgb2xkIGhlYWQgb2YKb2xkX3BhcmVudC0+Y2hpbGRyZW4uCgpXaGVuIHJl
Y3Vyc2lvbiByZXR1cm5zIHRvIGNsa19jaGFuZ2VfcmF0ZShvbGRfcGFyZW50KSwgYWR2YW5jaW5n
IHRvIHRtcApyZWxvYWRzIHRoZSBuZXh0IHBvaW50ZXIgZnJvbSBjb3JlLT5jaGlsZF9ub2RlLm5l
eHQsIHNraXBzIGNvcmUgYmVjYXVzZQpjb3JlLT5uZXdfcGFyZW50ICE9IG9sZF9wYXJlbnQsIGFu
ZCByZXdpbmRzIHRoZSBsb29wIHRvIHJ1bgpjbGtfY2hhbmdlX3JhdGUoKSBhIHNlY29uZCB0aW1l
IG9uIGFscmVhZHktdmlzaXRlZCBzaWJsaW5ncy4KCk5vdGUgdGhhdCBvbiBhIHN1Y2Nlc3NmdWwg
c3dpdGNoIGluIHRoZSBzYW1lIHRvcG9sb2d5LCByZWxvY2F0aW5nIHRtcCBvbnRvCm5ld19wYXJl
bnQtPmNoaWxkcmVuIGFscmVhZHkgY2F1c2VzIHRoZSBsb29wIHRvIGp1bXAgaW50bwpuZXdfcGFy
ZW50LT5jaGlsZHJlbiBhbmQgc2tpcCBhbnkgcmVtYWluaW5nIHNpYmxpbmdzIGFmdGVyIGNvcmUu
CgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0
LzIwMjYxMjE4LWNsay1jY2YtcmFuZ2UtZml4dXBzLXYxLTAtM2M1MTVhMDRhN2Y0QGJheWxpYnJl
LmNvbT9wYXJ0PTMKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFk
ZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LWFtbG9naWMK
