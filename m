Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B796606A334
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 19:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3pwA842d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIuPjp5x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ojXdckwoyK/APqQvuKBWdf1BUGRUvJpflF+sm9UsikQ=; b=3pwA842dzBgty9sxV+MSI0tfVH
	tCodOUO98ccuNefOICzJY+ajwqlndjRliLpz+k7qBU+GSKu/x3cTjt/N5XtJiZFEx/h54jyoTIwtt
	y1cdYn7n1qQDEMo4Wxip9IAYZtf9YYj+FRfr/unJNJEzw50BKIDtNYP6D6vRjuxTbPpJnjQ/91dHO
	g10VfHqCBI+VCLiWpSPya5Q12Ap6ip4fyTiPdac9UoAdE9M/W+qcxm5GztvMPbSAsLPJ4arQ7avQS
	Pmcp3mvwq5NrsnO/4UuHTCEtnCyRzahpKHAOjZdmkZGLS+niavQYyuJtPdkcHrJ4iJjSBkvvF7oyA
	kjmjaAjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCid-0000000Fqiq-49hI;
	Thu, 03 Dec 2026 19:43:52 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCiY-0000000FqiY-3xlm
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 19:43:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F24B0600E6;
	Thu,  3 Dec 2026 19:43:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 860091F000C2;
	Thu,  3 Dec 2026 19:43:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327025;
	bh=3tRACrRJRUvAflUniPBqo50iiA9qK4ULpl/JtZq9qiM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XIuPjp5xlyF3o2u+hWyt8g1ne1GlqaVBBBbG8KF8NlE5uMJBTR3RrWzSmHn9v6/zc
	 C1wLIbqFaLKH2lLpYkR+dLHILzo4Sv8kQksKS9wxZdLuSPhqw+O29oEnzn0NQBX5xm
	 HnDlTcYNdot0h7xF+2hIil9b2oWAocLGdIr9keTz+MVHzyEzaWeUCOM9r3bkGHcPYd
	 nWn3V+Kchzv5WvPsMkuiSFN2hI3lXeyMzyRzHF8j+PDB+g6r+CWTkFBAaUIhkghL47
	 R184Yb/XfXf+/LEInPI1gtGGKzUO1DlsA37aCf8ErCROAcdEoMBzEGh4U2fdppxv0v
	 6wRaP9y3Oycxg==
Message-ID: <sashiko-outbox-248536@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/9] drm/meson: honor framebuffer offsets for the
 primary plane
To: "Guillaume La Roque" <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261203-meson-g12a-osd2-v2-1-8a4a57d32e20@baylibre.com>
References: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
 <20261203-meson-g12a-osd2-v2-1-8a4a57d32e20@baylibre.com>
Date: Thu, 03 Dec 2026 19:43:45 +0000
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
bGlkYXRlZCBmYi0+b2Zmc2V0c1swXSBhbGlnbm1lbnQgaW4KICBtZXNvbl9wbGFuZV9hdG9taWNf
dXBkYXRlKCkKLS0KCmNvbW1pdCA4ZDhmYWFhZDg1ODlkNTQ3MGVlNDNkZjc4M2FmOGEwMmExODAx
NTBlCkF1dGhvcjogR3VpbGxhdW1lIExhIFJvcXVlIDxnbGFyb3F1ZUBiYXlsaWJyZS5jb20+Cgpk
cm0vbWVzb246IGhvbm9yIGZyYW1lYnVmZmVyIG9mZnNldHMgZm9yIHRoZSBwcmltYXJ5IHBsYW5l
CgpUaGlzIGNvbW1pdCBhZGRzIGZiLT5vZmZzZXRzWzBdIHRvIGdlbS0+ZG1hX2FkZHIgd2hlbiBj
b21wdXRpbmcKcHJpdi0+dml1Lm9zZDFfYWRkciBpbiBtZXNvbl9wbGFuZV9hdG9taWNfdXBkYXRl
KCkuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vbWVzb24vbWVzb25fcGxhbmUuYyBi
L2RyaXZlcnMvZ3B1L2RybS9tZXNvbi9tZXNvbl9wbGFuZS5jCj4gaW5kZXggNzZlYjhiODBhZDhh
NS4uNjM5MjM0ZDJmOWQ0MiAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vbWVzb24vbWVz
b25fcGxhbmUuYwo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9tZXNvbi9tZXNvbl9wbGFuZS5jCj4g
QEAgLTM2OCw3ICszNjgsNyBAQCBzdGF0aWMgdm9pZCBtZXNvbl9wbGFuZV9hdG9taWNfdXBkYXRl
KHN0cnVjdCBkcm1fcGxhbmUgKnBsYW5lLAo+ICAJLyogVXBkYXRlIENhbnZhcyB3aXRoIGJ1ZmZl
ciBhZGRyZXNzICovCj4gIAlnZW0gPSBkcm1fZmJfZG1hX2dldF9nZW1fb2JqKGZiLCAwKTsKPiAg
Cj4gLQlwcml2LT52aXUub3NkMV9hZGRyID0gZ2VtLT5kbWFfYWRkcjsKPiArCXByaXYtPnZpdS5v
c2QxX2FkZHIgPSBnZW0tPmRtYV9hZGRyICsgZmItPm9mZnNldHNbMF07CgpbU2V2ZXJpdHk6IE1l
ZGl1bV0KQ2FuIGFuIHVuYWxpZ25lZCBmYi0+b2Zmc2V0c1swXSBtaXNwcm9ncmFtIHRoZSBDYW52
YXMgb3IgQUZCQyBzY2Fub3V0CmFkZHJlc3MgaGVyZT8KCk5laXRoZXIgZHJtX2dlbV9mYl9jcmVh
dGUoKSBub3IgbWVzb25fcGxhbmVfYXRvbWljX2NoZWNrKCkgY2hlY2tzCmZiLT5vZmZzZXRzWzBd
IGFsaWdubWVudC4gIEZvciBsaW5lYXIgc2Nhbm91dCwgbWVzb25fY2FudmFzX2NvbmZpZygpIHdy
aXRlcwooKGFkZHIgKyA3KSA+PiAzKSB0byBETUNfQ0FWX0xVVF9EQVRBTCwgc2lsZW50bHkgcm91
bmRpbmcgdW5hbGlnbmVkIG9mZnNldHMKdXAgYnkgdXAgdG8gNyBieXRlcyBhbmQgcmVhZGluZyBw
YXN0IGEgdGlnaHRseSBzaXplZCBHRU0gYnVmZmVyLgoKRm9yIEdYTSBBRkJDLCBtZXNvbl9neG1f
YWZiY2Rfc2V0dXAoKSBzaGlmdHMgb3NkMV9hZGRyID4+IDQgZm9yCk9TRDFfQUZCQ0RfSERSX1BU
UiBhbmQgT1NEMV9BRkJDRF9GUkFNRV9QVFIgd2hpbGUga2VlcGluZyB0aGUgbG93IGJpdHMgaW4K
T1NEMV9BRkJDRF9DSFJPTUFfUFRSLCB0cnVuY2F0aW5nIG5vbi0xNi1ieXRlLWFsaWduZWQgb2Zm
c2V0cy4KCkZvciBHMTJBIEFGQkMsIG1lc29uX2cxMmFfYWZiY2Rfc2V0dXAoKSB3cml0ZXMgb3Nk
MV9hZGRyIGRpcmVjdGx5IHRvClZQVV9NQUZCQ19IRUFERVJfQlVGX0FERFJfTE9XX1MwIHdpdGhv
dXQgY2hlY2tpbmcgNjQtYnl0ZSBBRkJDIGhlYWRlcgphbGlnbm1lbnQuCgpTaG91bGQgbWVzb25f
cGxhbmVfYXRvbWljX2NoZWNrKCkgcmVqZWN0IGZyYW1lYnVmZmVycyB3aG9zZSBmYi0+b2Zmc2V0
c1swXQp2aW9sYXRlcyB0aGUgQ2FudmFzICg4LWJ5dGUpIG9yIEFGQkMgKDE2LzY0LWJ5dGUpIGFs
aWdubWVudCByZXF1aXJlbWVudHM/CgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9z
YXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjAzLW1lc29uLWcxMmEtb3NkMi12Mi0wLThhNGE1
N2QzMmUyMEBiYXlsaWJyZS5jb20/cGFydD0xCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxv
Z2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
