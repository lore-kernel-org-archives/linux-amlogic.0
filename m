Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D10A8606A680
	for <linux-amlogic@archiver.kernel.org>; Sat,  5 Dec 2026 02:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l+0tprT/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8XMoiUK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gEHEnRyDXNCuTp57IaUpH/gPXyKTcFtpiJxdRh3333Q=; b=l+0tprT/h4pYfyCn4gwME7co+3
	DQfMyWPc4VS95Ui8ol9XGTQZbJunBAMlGNHbb3Qutdu4gphyeRJcWfXysffH/RoDffW0J6cyCyjeN
	tnk4WGXk7xZYjlgemGYzUa0197oTKs2eySvB4NLu1WaRfak3iCQKFhxiZYvQXCUvgly/N+k2qcImv
	DFnz694VtIrPtU9GTpvCkUBpyqgFjnPzx8fsoxQ1lHl6m09KfugOUnERm+2qeK3zLfp9J3M3DFiK6
	73stU5LTTNatvnDWJvBvcQmpdvpwHUdnUKSUQKilkyU4/iLLGO5Ks+Jz5bCGIK9eMtlrB8dUBxhEr
	fOt8HZhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZfbC-00000001uSb-3s9X;
	Sat, 05 Dec 2026 02:34:09 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZfb8-00000001uSQ-3wwU
	for linux-amlogic@lists.infradead.org;
	Sat, 05 Dec 2026 02:34:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5789A43A33;
	Sat,  5 Dec 2026 02:34:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 128B31F00936;
	Sat,  5 Dec 2026 02:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796438042;
	bh=suqTL/ISZ4FTZBzfIjCW6IG4yFkJRYzkSg4lDhkP2p0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O8XMoiUKUH+XohlsM9Vc+KsqD/tBtDCHvV0DvksLuDX2CQPbOO8sUHtYnUJcFsGMx
	 Su0iXSyEgPbUC2xXM5oFF08Z9RsfkpKuBoR62Y1QwzUqw0fS6hdUOg5jCv7hsvNEe/
	 pPnlNVrDWjY+oekVlc/o3wMAgQksV3UaJbcNbpG/fCEvSVuFyP5i90z0t8h8Ze40ee
	 Rre+W1RyydrNXpQvWtq0ZK66DrRyceH4v4mkNhPGcgTV8cI+hlQGg5YUctZ80EAajn
	 Isdglcg2Q1Jj3l+nkkyIkDursMGARfnE6Ek7sQ+tXs3vqb6dhdxYsEqLbaczrdcwmN
	 ISb99RB+Uyp3A==
Message-ID: <sashiko-outbox-250945@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/meson: skip invisible planes in atomic_update
To: "Shirong Zhao" <shxzhaosr@163.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261205021754.64-1-shxzhaosr@163.com>
References: <20261205021754.64-1-shxzhaosr@163.com>
Date: Sat, 05 Dec 2026 02:34:01 +0000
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBkcm0vbWVzb246IGludmlz
aWJsZSBwbGFuZSBza2lwIGxlYXZlcyBPU0QxIGVuYWJsZWQgY2F1c2luZyBETUEKICBVQUYKLSBb
TG93XSBkcm0vbWVzb246IEZpeGVzIHRhZyBjaXRlcyBiYmJlNzc1ZWM1YjUgaW5zdGVhZCBvZiA3
ZGI2NDdhYThiMTMKLS0KCmNvbW1pdCAyODk3MDI0ZTRjMzcxMDk5Nzk5OWIxZGUxMTk1OTk2NmEx
OTVhNjFiCkF1dGhvcjogU2hpcm9uZyBaaGFvIDxzaHh6aGFvc3JAMTYzLmNvbT4KCj4gZHJtL21l
c29uOiBza2lwIGludmlzaWJsZSBwbGFuZXMgaW4gYXRvbWljX3VwZGF0ZQo+Cj4gbWVzb25fcGxh
bmVfYXRvbWljX3VwZGF0ZSgpIGNvbXB1dGVzIHRoZSBzY2FsZXIgcGhhc2Ugc3RlcHMgYXMKPgo+
ICAgICAgICAgaGZfcGhhc2Vfc3RlcCA9ICgoc3JjX3cgPDwgMTgpIC8gZHN0X3cpIDw8IDY7Cj4g
ICAgICAgICB2Zl9waGFzZV9zdGVwID0gKHNyY19oIDw8IDIwKSAvIGRzdF9oOwo+Cj4gd2l0aG91
dCBjaGVja2luZyBuZXdfc3RhdGUtPnZpc2libGUuICBXaGVuIHVzZXJzcGFjZSBzdWJtaXRzIGEg
emVybwo+IGRlc3RpbmF0aW9uIHNpemUgdGhyb3VnaCB0aGUgYXRvbWljIGlvY3RsLAo+IGRybV9h
dG9taWNfaGVscGVyX2NoZWNrX3BsYW5lX3N0YXRlKCkgbWFya3MgdGhlIHBsYW5lIGludmlzaWJs
ZSBidXQKPiBkcm1fYXRvbWljX2hlbHBlcl9jb21taXRfcGxhbmVzKCkgc3RpbGwgY2FsbHMgLT5h
dG9taWNfdXBkYXRlKCkgZm9yIGEKPiBwbGFuZSB0aGF0IGtlZXBzIGl0cyBDUlRDLCBzbyBkc3Rf
dy9kc3RfaCBjYW4gYmUgMCBhbmQgdGhlIGRpdmlzaW9ucwo+IGFib3ZlIHJhaXNlIGEgZGl2aWRl
IGVycm9yLgo+Cj4gUmV0dXJuIGVhcmx5IGZvciBhbiBpbnZpc2libGUgcGxhbmUuCj4KPiBGaXhl
czogYmJiZTc3NWVjNWI1ICgiZHJtOiBBZGQgc3VwcG9ydCBmb3IgQW1sb2dpYyBNZXNvbiBHcmFw
aGljIENvbnRyb2xsZXIiKQo+IFNpZ25lZC1vZmYtYnk6IFNoaXJvbmcgWmhhbyA8c2h4emhhb3Ny
QDE2My5jb20+CgpbU2V2ZXJpdHk6IExvd10KU2hvdWxkIHRoZSBGaXhlcyB0YWcgY2l0ZSA3ZGI2
NDdhYThiMTMgKCJkcm0vbWVzb246IEFkZCBwcmltYXJ5IHBsYW5lCnNjYWxpbmciKSBpbnN0ZWFk
PyAgQ29tbWl0IGJiYmU3NzVlYzViNSAoImRybTogQWRkIHN1cHBvcnQgZm9yIEFtbG9naWMKTWVz
b24gR3JhcGhpYyBDb250cm9sbGVyIikgZGlkIG5vdCBoYXZlIHRoZSBzY2FsZXIgcGhhc2Utc3Rl
cCBkaXZpc2lvbnMKYnkgZHN0X3cgYW5kIGRzdF9oLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9n
cHUvZHJtL21lc29uL21lc29uX3BsYW5lLmMgYi9kcml2ZXJzL2dwdS9kcm0vbWVzb24vbWVzb25f
cGxhbmUuYwo+IGluZGV4IGMxN2FmZTY3MTJmOTMuLjgwZDY4NWI4NzVhNzQgMTAwNjQ0Cj4gLS0t
IGEvZHJpdmVycy9ncHUvZHJtL21lc29uL21lc29uX3BsYW5lLmMKPiArKysgYi9kcml2ZXJzL2dw
dS9kcm0vbWVzb24vbWVzb25fcGxhbmUuYwo+IEBAIC0xNTIsNiArMTUyLDE1IEBAIHN0YXRpYyB2
b2lkIG1lc29uX3BsYW5lX2F0b21pY191cGRhdGUoc3RydWN0IGRybV9wbGFuZSAqcGxhbmUsCj4g
IAlpbnQgdmZfYmFua19sZW47Cj4gIAl1OCBjYW52YXNfaWRfb3NkMTsKPiAgCj4gKwkvKgo+ICsJ
ICogQSB6ZXJvIGRlc3RpbmF0aW9uIHNpemUgbWFrZXMgdGhlIHBsYW5lIGludmlzaWJsZSwgYnV0
Cj4gKwkgKiBkcm1fYXRvbWljX2hlbHBlcl9jb21taXRfcGxhbmVzKCkgc3RpbGwgY2FsbHMgLT5h
dG9taWNfdXBkYXRlKCkgZm9yCj4gKwkgKiBwbGFuZXMgdGhhdCBrZWVwIHRoZWlyIENSVEMuICBU
aGUgc2NhbGVyIGZhY3RvciBjb21wdXRhdGlvbiBiZWxvdwo+ICsJICogZGl2aWRlcyBieSBkc3Rf
dy9kc3RfaCwgc28gYmFpbCBvdXQgZm9yIGFuIGludmlzaWJsZSBwbGFuZS4KPiArCSAqLwo+ICsJ
aWYgKCFuZXdfc3RhdGUtPnZpc2libGUpCj4gKwkJcmV0dXJuOwo+ICsKPiAgCS8qCj4gIAkgKiBV
cGRhdGUgQ29vcmRpbmF0ZXMKPiAgCSAqIFVwZGF0ZSBGb3JtYXRzCgpbU2V2ZXJpdHk6IEhpZ2hd
CkRvZXMgcmV0dXJuaW5nIGVhcmx5IGhlcmUgbGVhdmUgT1NEMSBlbmFibGVkIGFuZCBzY2Fubmlu
ZyBvdXQgdGhlCnByZXZpb3VzIGZyYW1lYnVmZmVyJ3MgRE1BIGFkZHJlc3M/CgpXaGVuIGEgdmlz
aWJsZSBwbGFuZSBiZWNvbWVzIGludmlzaWJsZSB3aGlsZSBrZWVwaW5nIGl0cyBDUlRDLApkcm1f
YXRvbWljX2hlbHBlcl9jb21taXRfcGxhbmVzKCkgc2tpcHMgLT5hdG9taWNfZGlzYWJsZSgpIGFu
ZCBjYWxscwptZXNvbl9wbGFuZV9hdG9taWNfdXBkYXRlKCkgaW5zdGVhZC4gIEJhaWxpbmcgb3V0
IGxlYXZlcwpwcml2LT52aXUub3NkMV9lbmFibGVkIHRydWUgYW5kIHByaXYtPnZpdS5vc2QxX2Fk
ZHIgc2V0IHRvIHRoZSBvbGQgYnVmZmVyLgoKbWVzb25fY3J0Y19hdG9taWNfZmx1c2goKSB0aGVu
IHN0aWxsIHNldHMgcHJpdi0+dml1Lm9zZDFfY29tbWl0LCBzbwptZXNvbl9jcnRjX2lycSgpIGtl
ZXBzIHByb2dyYW1taW5nIE9TRDEgd2l0aCB0aGF0IHN0YWxlIGFkZHJlc3MuICBJZiB0aGUKY29t
bWl0IHJlcGxhY2VkIHRoZSBmcmFtZWJ1ZmZlciwgZnJlZWluZyB0aGUgb2xkIEdFTSBidWZmZXIg
cmVzdWx0cyBpbiBhCkRNQSB1c2UtYWZ0ZXItZnJlZSB3aGlsZSBPU0QxIGNvbnRpbnVlcyBzY2Fu
bmluZyBpdCBvdXQuCgpDYWxsaW5nIG1lc29uX3BsYW5lX2F0b21pY19kaXNhYmxlKHBsYW5lLCBz
dGF0ZSkgYmVmb3JlIHJldHVybmluZyB3b3VsZApkaXNhYmxlIE9TRDEgYW5kIGNsZWFyIHByaXYt
PnZpdS5vc2QxX2VuYWJsZWQuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNo
aWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjA1MDIxNzU0LjY0LTEtc2h4emhhb3NyQDE2My5jb20/
cGFydD0xCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwps
aW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5v
cmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxv
Z2ljCg==
