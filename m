Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA36606A333
	for <linux-amlogic@archiver.kernel.org>; Tue, 22 Dec 2026 21:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lNUPyk5L;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1xX0qqt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zbcVNfuyOtNUG+V4tLuklGmPb3rxWXP3mZTeySEa+sE=; b=lNUPyk5LgbkvhkRGuQShcPC6v+
	/FmVQzc4b5Y6dOFNUL42AJFRCahdS9BsJJWDcZ2Uo5TgLQPshSVnC7GO3msBZ+khwTp0By4DQGeiq
	0LyCZkJwZPlSCasL4vFjJJveJb1fpcQECrUdD3WfkPnzPZP5coQ/OKzsvEGKj05DOdElzUffTMw/+
	Lzm3wNtXlgJi2fYQBTtknEDR0RGAnzRKAbySuKUZ7Zq/U0c/0iUJeDsW/EZpWTELIVF8h9K1xLWbg
	gqyOB86+6VNmorsAqJZ5T6RcibAR1JjNLtd/tms3Fy5iTZUHxjXrafRpyGAF+XVshmORpfsPh/Mwb
	dy2xNMIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6ym-0000000BaFt-23kX;
	Tue, 22 Dec 2026 21:01:04 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6yl-0000000BaFl-3X2z
	for linux-amlogic@lists.infradead.org;
	Tue, 22 Dec 2026 21:01:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A22A542E69;
	Tue, 22 Dec 2026 21:01:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 605491F000D9;
	Tue, 22 Dec 2026 21:01:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973262;
	bh=pPo15jwdP3ERov4w/ZnsKwnJ00J6+6WwhkWCsl2wS44=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R1xX0qqt45CVlpCQlfodGHz6l2wDS339f5jZsYAn370FXZysYVLddI/CljTl2ELVm
	 lQ5V3LD8iGlxj5VD2TLE3FVWOo+1dk+3umxRopooxfLkVZHnWxqf5y69YZ87nIe1le
	 9b5MNZ9dtHYc20U9DsGZsyo3AF3viL1ltAlIRVu3FfVXoYYq3b7NR3Qwx3rg3hXmj6
	 glyT5ErhTuvcM/5l4DzewykmbZqRZSwI5Vg+lc8xJPx2BBe6sYfgmZ16+JvkwqP9Tu
	 45mz/pGcrt3zUD1oisgx15ceut9jmzmus9aw09RwK6Ox07hF4wkq7Ay7MGf1hqvdq2
	 dB5LoBO1dzcbg==
Message-ID: <sashiko-outbox-284987@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 08/13] clk: meson: gxbb: only expose vid_pll
 input 4 for vclk2_sel
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261222-aml_pll_clock-v4-8-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
 <20261222-aml_pll_clock-v4-8-ea35e7707803@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 21:01:01 +0000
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gY2xrOiBtZXNvbjogZ3hi
Yjogb21pdHRpbmcgbXV4IHZhbHVlIDAgb3JwaGFucyB2Y2xrMl9zZWwgYXQKICBwcm9iZQotLQoK
Y29tbWl0IDczZTA2YzI3ZmNlOTZmOTMwZDA5ODExNTg2MzY3Y2Q1NDU1YjgwYWMKQXV0aG9yOiBS
b25hbGQgQ2xhdmVhdSA8bGludXgta2VybmVsLWRldkBhbGllbC5mcj4KCmNsazogbWVzb246IGd4
YmI6IG9ubHkgZXhwb3NlIHZpZF9wbGwgaW5wdXQgNCBmb3IgdmNsazJfc2VsCgpUaGlzIGNvbW1p
dCBnaXZlcyBneGJiX3ZjbGsyX3NlbCBpdHMgb3duIHBhcmVudCBhcnJheSBhbmQgbXV4IHZhbHVl
IHRhYmxlCnRoYXQgb21pdCBoYXJkd2FyZSBpbnB1dCAwLCBzbyBjbGtfc2V0X3BhcmVudCgpIHNl
bGVjdHMgaW5wdXQgNCBmb3IgdmlkX3BsbC4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvY2xrL21l
c29uL2d4YmIuYyBiL2RyaXZlcnMvY2xrL21lc29uL2d4YmIuYwo+IGluZGV4IGIyM2FhNDEzYmE5
YWIuLjA5ODUwMTYwZDdhNWYgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9jbGsvbWVzb24vZ3hiYi5j
Cj4gKysrIGIvZHJpdmVycy9jbGsvbWVzb24vZ3hiYi5jCj4gQEAgLTIwODIsMTEgKzIwODIsMjQg
QEAgc3RhdGljIHN0cnVjdCBjbGtfcmVnbWFwIGd4YmJfdmNsa19zZWwgPSB7Cj4gIAl9LAo+ICB9
Owo+ICAKPiArc3RhdGljIGNvbnN0IHN0cnVjdCBjbGtfaHcgKmd4YmJfdmNsazJfcGFyZW50c1td
ID0gewo+ICsJJmd4YmJfZmNsa19kaXY0Lmh3LAkvKiBodyB2YWx1ZSAxICovCj4gKwkmZ3hiYl9m
Y2xrX2RpdjMuaHcsCS8qIDIgKi8KPiArCSZneGJiX2ZjbGtfZGl2NS5odywJLyogMyAqLwo+ICsJ
Jmd4YmJfdmlkX3BsbC5odywJLyogNCAqLwo+ICsJJmd4YmJfZmNsa19kaXY3Lmh3LAkvKiA1ICov
Cj4gKwkmZ3hiYl9tcGxsMS5odywJCS8qIDYgKi8KPiArfTsKPiArCj4gKy8qIElucHV0IDAgaXMg
YSBkdXBsaWNhdGUgb2YgdmlkX3BsbCAoaW5wdXQgNCksIGxlYXZlIGl0IG91dCAqLwo+ICtzdGF0
aWMgdTMyIGd4YmJfdmNsazJfcGFyZW50c192YWxfdGFibGVbXSA9IHsgMSwgMiwgMywgNCwgNSwg
NiB9Owo+ICsKPiAgc3RhdGljIHN0cnVjdCBjbGtfcmVnbWFwIGd4YmJfdmNsazJfc2VsID0gewo+
ICAJLmRhdGEgPSAmKHN0cnVjdCBjbGtfcmVnbWFwX211eF9kYXRhKXsKPiAgCQkub2Zmc2V0ID0g
SEhJX1ZJSURfQ0xLX0NOVEwsCj4gIAkJLm1hc2sgPSAweDcsCj4gIAkJLnNoaWZ0ID0gMTYsCj4g
KwkJLnRhYmxlID0gZ3hiYl92Y2xrMl9wYXJlbnRzX3ZhbF90YWJsZSwKPiAgCX0sCj4gIAkuaHcu
aW5pdCA9ICYoc3RydWN0IGNsa19pbml0X2RhdGEpewo+ICAJCS5uYW1lID0gInZjbGsyX3NlbCIs
Cj4gQEAgLTIwOTYsOCArMjEwOSw4IEBAIHN0YXRpYyBzdHJ1Y3QgY2xrX3JlZ21hcCBneGJiX3Zj
bGsyX3NlbCA9IHsKPiAgCQkgKiB2aWRfcGxsLCBmY2xrX2RpdjQsIGZjbGtfZGl2MywgZmNsa19k
aXY1LAo+ICAJCSAqIHZpZF9wbGwsIGZjbGtfZGl2NywgbXAxCj4gIAkJICovCj4gLQkJLnBhcmVu
dF9od3MgPSBneGJiX3ZjbGtfcGFyZW50cywKPiAtCQkubnVtX3BhcmVudHMgPSBBUlJBWV9TSVpF
KGd4YmJfdmNsa19wYXJlbnRzKSwKPiArCQkucGFyZW50X2h3cyA9IGd4YmJfdmNsazJfcGFyZW50
cywKPiArCQkubnVtX3BhcmVudHMgPSBBUlJBWV9TSVpFKGd4YmJfdmNsazJfcGFyZW50cyksCj4g
IAkJLmZsYWdzID0gQ0xLX1NFVF9SQVRFX05PX1JFUEFSRU5UIHwgQ0xLX0dFVF9SQVRFX05PQ0FD
SEUsCj4gIAl9LAo+ICB9OwoKW1NldmVyaXR5OiBNZWRpdW1dCkRvZXMgb21pdHRpbmcgaGFyZHdh
cmUgdmFsdWUgMCBmcm9tIGd4YmJfdmNsazJfcGFyZW50c192YWxfdGFibGUgb3JwaGFuCnZjbGsy
X3NlbCBhdCBwcm9iZSB3aGVuIEhISV9WSUlEX0NMS19DTlRMWzE4OjE2XSBpcyBhdCBpdHMgcmVz
ZXQgdmFsdWUgb2YgMD8KCk5laXRoZXIgZ3hiYl9jbGtjX2RhdGEgbm9yIGd4bF9jbGtjX2RhdGEg
ZGVmaW5lcyBpbml0X3JlZ3MgdG8gbWlncmF0ZQpISElfVklJRF9DTEtfQ05UTFsxODoxNl0gYXdh
eSBmcm9tIDAgYmVmb3JlIGNsb2NrIHJlZ2lzdHJhdGlvbi4gIER1cmluZwpwcm9iZSwgY2xrX3Jl
Z21hcF9tdXhfZ2V0X3BhcmVudCgpIGNhbGxzIGNsa19tdXhfdmFsX3RvX2luZGV4KCkgd2l0aCAw
LAp3aGljaCByZXR1cm5zIC1FSU5WQUwgYW5kIGdldHMgdHJ1bmNhdGVkIHRvIGEgdTggbGFyZ2Vy
IHRoYW4gbnVtX3BhcmVudHMuCgpfX2Nsa19jb3JlX2luaXQoKSB0aGVuIHB1dHMgdmNsazJfc2Vs
IGFuZCBpdHMgZG93bnN0cmVhbSBzdWJ0cmVlIG9uCmNsa19vcnBoYW5fbGlzdCB3aXRoIGEgTlVM
TCBwYXJlbnQgYW5kIDAgSHogcmF0ZS4gIFdpdGgKQ0xLX1NFVF9SQVRFX05PX1JFUEFSRU5UIHNl
dCwgY2xrX3NldF9yYXRlKCkgY2Fubm90IHJlcGFyZW50IGl0IG91dCBvZgpvcnBoYW4gc3RhdGUs
IGFuZCBjbGtfcHJlcGFyZV9lbmFibGUoKSB3aWxsIG5vdCBwcm9wYWdhdGUgdG8gZ3hiYl92aWRf
cGxsLgoKRXZlbiBhZnRlciBtZXNvbl92ZW5jaV9jdmJzX2Nsb2NrX2NvbmZpZygpIHdyaXRlcyBp
bnB1dCA0IGRpcmVjdGx5IHZpYQpyZWdtYXAsIENMS19HRVRfUkFURV9OT0NBQ0hFIHJlY2FsY3Vs
YXRlcyBhZ2FpbnN0IHRoZSBjYWNoZWQgTlVMTCBwYXJlbnQsCmxlYXZpbmcgdmNsazJfc2VsIHN0
dWNrIG9ycGhhbmVkIGF0IDAgSHouICBNaWdyYXRpbmcgSEhJX1ZJSURfQ0xLX0NOVExbMTg6MTZd
CmZyb20gMCB0byA0IGluIGluaXRfcmVncyBvciBhIGN1c3RvbSBpbml0IGNhbGxiYWNrIHdvdWxk
IGF2b2lkIHRoaXMgb24gYm9vdC4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nh
c2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMjItYW1sX3BsbF9jbG9jay12NC0wLWVhMzVlNzcw
NzgwM0BhbGllbC5mcj9wYXJ0PTgKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlz
dHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2xpbnV4LWFtbG9naWMK
