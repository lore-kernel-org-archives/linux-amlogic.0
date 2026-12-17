Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2101606A331
	for <linux-amlogic@archiver.kernel.org>; Thu, 17 Dec 2026 18:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G0ArZIeb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gToM7KZs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bgIZlE5JrJTY4qX1jKWKQYZdPvRNxCftsPKj3JxO80A=; b=G0ArZIeb4/YsK6Lj+eRi4k15p8
	7KRKf//U+rbp9H2ONJOJSe0LHXsRKLGCqSL31VQMuM7P80BUDO/zo6vqM3Y0rWRGXby25/txl01Ea
	z2Hf25vn1xdHjUT5cg364bpHqNiU17lPvhSDGyR0odQfe/2l66IS7LYblyZ3WY1kxrh8eElKpiJC9
	XDLY3S/jTQAZQgoBuy6bVxWpXo++WkpaOxYOBu/heWunHZwPdzwoWVyBhnh0zpKZDOG865qUGk9wi
	qdXjpZlj7JxaUcKn+i1mGOAMCwxYqDWOZUmvG6TCd2jHXFzTxLgT/ZLNZK2oPqS5ry79eXv3QPFok
	VTKT+qcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGKY-000000008A4-2R4u;
	Thu, 17 Dec 2026 18:35:54 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGKX-00000000893-0I1r
	for linux-amlogic@lists.infradead.org;
	Thu, 17 Dec 2026 18:35:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B998C411AE;
	Thu, 17 Dec 2026 18:35:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 781281F000D9;
	Thu, 17 Dec 2026 18:35:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532552;
	bh=RRvbVFEjY2RraNkuKGEaDwbU7/BaiYJtLPX30D1VCxg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gToM7KZs0nrbmiMMSbyyck3rGvlIJJLFkEUR+71zbdxbPlAKk92DljLjMNsJ8uxNA
	 UjkWkUKQySWbzpZOlAeUkwLTHesINRNVwfztlcJsdnxVnsMwILPm85pzwC4JNsOI6k
	 9Jecro8IYbnwJ2IT5de/HAIYb7EZGJMA3a/dFg/3g5v8ShLwWuZOiYE1Ut0r9a9gUu
	 UY8fzN8IpdMqlreeAAYRroiH+LBFu2zo4MGjOrNoYS6JM/SJVMvnHgvqE+sfO4ItZc
	 D0NHN4aPjJFYTHNNMMON4zEBsHYlbBeVbveKeJdkKUv7+lDmoYc2BvXjkUzT/etqSw
	 RU4RwZRaUkvSA==
Message-ID: <sashiko-outbox-275928@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v3 08/11] clk: meson: gxbb: only expose vid_pll
 input 4 for vclk2_sel
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261217-aml_pll_clock-v3-8-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
 <20261217-aml_pll_clock-v3-8-a4a73d5a8d9a@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 18:35:51 +0000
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gY2xrOiBtZXNvbjogZ3hi
Yjogb21pdHRpbmcgbXV4IHZhbHVlIDAgb3JwaGFucyB2Y2xrMl9zZWwgYXQKICBwcm9iZQotLQoK
Y29tbWl0IDA5ODI1ODk1OTg3ZTAxMTBiNzZiYjAwYTA5MGVkZjAzODhiNDk0ODYKQXV0aG9yOiBS
b25hbGQgQ2xhdmVhdSA8bGludXgta2VybmVsLWRldkBhbGllbC5mcj4KCmNsazogbWVzb246IGd4
YmI6IG9ubHkgZXhwb3NlIHZpZF9wbGwgaW5wdXQgNCBmb3IgdmNsazJfc2VsCgpUaGlzIGNvbW1p
dCBnaXZlcyBneGJiX3ZjbGsyX3NlbCBpdHMgb3duIHBhcmVudCBhcnJheSBhbmQgbXV4IHZhbHVl
IHRhYmxlCm9taXR0aW5nIGhhcmR3YXJlIGlucHV0IDAsIHNvIHRoYXQgY2xrX3NldF9wYXJlbnQo
KSBzZWxlY3RzIGlucHV0IDQgZm9yCmd4YmJfdmlkX3BsbCBpbnN0ZWFkIG9mIGlucHV0IDAuCgo+
IGRpZmYgLS1naXQgYS9kcml2ZXJzL2Nsay9tZXNvbi9neGJiLmMgYi9kcml2ZXJzL2Nsay9tZXNv
bi9neGJiLmMKPiBpbmRleCBjZDNiYzQ2MGUwNDJjLi5hZTQ1OWEwYmFkYWUxIDEwMDY0NAo+IC0t
LSBhL2RyaXZlcnMvY2xrL21lc29uL2d4YmIuYwo+ICsrKyBiL2RyaXZlcnMvY2xrL21lc29uL2d4
YmIuYwo+IEBAIC0yMDc3LDExICsyMDc3LDI0IEBAIHN0YXRpYyBzdHJ1Y3QgY2xrX3JlZ21hcCBn
eGJiX3ZjbGtfc2VsID0gewo+ICAJfSwKPiAgfTsKPiAgCj4gK3N0YXRpYyBjb25zdCBzdHJ1Y3Qg
Y2xrX2h3ICpneGJiX3ZjbGsyX3BhcmVudHNbXSA9IHsKPiArCSZneGJiX2ZjbGtfZGl2NC5odywJ
LyogaHcgdmFsdWUgMSAqLwo+ICsJJmd4YmJfZmNsa19kaXYzLmh3LAkvKiAyICovCj4gKwkmZ3hi
Yl9mY2xrX2RpdjUuaHcsCS8qIDMgKi8KPiArCSZneGJiX3ZpZF9wbGwuaHcsCS8qIDQgKi8KPiAr
CSZneGJiX2ZjbGtfZGl2Ny5odywJLyogNSAqLwo+ICsJJmd4YmJfbXBsbDEuaHcsCQkvKiA2ICov
Cj4gK307Cj4gKwo+ICsvKiBJbnB1dCAwIGlzIGEgZHVwbGljYXRlIG9mIHZpZF9wbGwgKGlucHV0
IDQpLCBsZWF2ZSBpdCBvdXQgKi8KPiArc3RhdGljIHUzMiBneGJiX3ZjbGsyX3BhcmVudHNfdmFs
X3RhYmxlW10gPSB7IDEsIDIsIDMsIDQsIDUsIDYgfTsKPiArCj4gIHN0YXRpYyBzdHJ1Y3QgY2xr
X3JlZ21hcCBneGJiX3ZjbGsyX3NlbCA9IHsKPiAgCS5kYXRhID0gJihzdHJ1Y3QgY2xrX3JlZ21h
cF9tdXhfZGF0YSl7Cj4gIAkJLm9mZnNldCA9IEhISV9WSUlEX0NMS19DTlRMLAo+ICAJCS5tYXNr
ID0gMHg3LAo+ICAJCS5zaGlmdCA9IDE2LAo+ICsJCS50YWJsZSA9IGd4YmJfdmNsazJfcGFyZW50
c192YWxfdGFibGUsCj4gIAl9LAo+ICAJLmh3LmluaXQgPSAmKHN0cnVjdCBjbGtfaW5pdF9kYXRh
KXsKPiAgCQkubmFtZSA9ICJ2Y2xrMl9zZWwiLAo+IEBAIC0yMDkxLDggKzIxMDQsOCBAQCBzdGF0
aWMgc3RydWN0IGNsa19yZWdtYXAgZ3hiYl92Y2xrMl9zZWwgPSB7Cj4gIAkJICogdmlkX3BsbCwg
ZmNsa19kaXY0LCBmY2xrX2RpdjMsIGZjbGtfZGl2NSwKPiAgCQkgKiB2aWRfcGxsLCBmY2xrX2Rp
djcsIG1wMQo+ICAJCSAqLwo+IC0JCS5wYXJlbnRfaHdzID0gZ3hiYl92Y2xrX3BhcmVudHMsCj4g
LQkJLm51bV9wYXJlbnRzID0gQVJSQVlfU0laRShneGJiX3ZjbGtfcGFyZW50cyksCj4gKwkJLnBh
cmVudF9od3MgPSBneGJiX3ZjbGsyX3BhcmVudHMsCj4gKwkJLm51bV9wYXJlbnRzID0gQVJSQVlf
U0laRShneGJiX3ZjbGsyX3BhcmVudHMpLAo+ICAJCS5mbGFncyA9IENMS19TRVRfUkFURV9OT19S
RVBBUkVOVCB8IENMS19HRVRfUkFURV9OT0NBQ0hFLAo+ICAJfSwKPiAgfTsKCltTZXZlcml0eTog
TWVkaXVtXQpDYW4gb21pdHRpbmcgaGFyZHdhcmUgdmFsdWUgMCBmcm9tIGd4YmJfdmNsazJfcGFy
ZW50c192YWxfdGFibGUgb3JwaGFuCnZjbGsyX3NlbCBhdCBwcm9iZT8KCkF0IHJlc2V0LCBISElf
VklJRF9DTEtfQ05UTFsxODoxNl0gaXMgMCBhbmQgbm90aGluZyByZXByb2dyYW1zIGl0IGJlZm9y
ZQpyZWdpc3RyYXRpb24uICBfX2Nsa19jb3JlX2luaXQoKSAtPiBjbGtfcmVnbWFwX211eF9nZXRf
cGFyZW50KCkgLT4KY2xrX211eF92YWxfdG9faW5kZXgoKSB0aGVuIHJldHVybnMgLUVJTlZBTCAo
dHJ1bmNhdGVkIHRvIHU4KSwgbGVhdmluZwp2Y2xrMl9zZWwgYW5kIGl0cyBkb3duc3RyZWFtIHN1
YnRyZWUgb3JwaGFuZWQgd2l0aCBhIE5VTEwgcGFyZW50IGFuZCAwIEh6LgoKV2l0aCBDTEtfU0VU
X1JBVEVfTk9fUkVQQVJFTlQsIGNsa19yb3VuZF9yYXRlKCkgb3IgY2xrX3NldF9yYXRlKCkgYmVm
b3JlCmFuIGV4cGxpY2l0IGNsa19zZXRfcGFyZW50KCkgcmV0dXJucyAwIGluc3RlYWQgb2YgcmVw
YXJlbnRpbmcuICBFdmVuIGFmdGVyCm1lc29uX3ZlbmNpX2N2YnNfY2xvY2tfY29uZmlnKCkgd3Jp
dGVzIDQgZGlyZWN0bHksIENMS19HRVRfUkFURV9OT0NBQ0hFCnJlY2FsY3VsYXRlcyBmcm9tIHRo
ZSBjYWNoZWQgTlVMTCBwYXJlbnQsIGtlZXBpbmcgY2xrX2dldF9yYXRlKCkgYXQgMCBIei4KCk1p
Z3JhdGluZyBISElfVklJRF9DTEtfQ05UTFsxODoxNl0gZnJvbSAwIHRvIDQgaW4gaW5pdF9yZWdz
IG9yIGEgY2xvY2sKaW5pdCBjYWxsYmFjayB3b3VsZCBhdm9pZCBvcnBoYW5pbmcgdmNsazJfc2Vs
IGF0IHByb2JlLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYv
Iy9wYXRjaHNldC8yMDI2MTIxNy1hbWxfcGxsX2Nsb2NrLXYzLTAtYTRhNzNkNWE4ZDlhQGFsaWVs
LmZyP3BhcnQ9OAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRl
YWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgt
YW1sb2dpYwo=
