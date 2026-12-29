Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E7E606A330
	for <linux-amlogic@archiver.kernel.org>; Tue, 29 Dec 2026 11:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mtu0Hhkb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MsM2oEAE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OaBYaufxVIOv+Q7kqVJhXCXJakqhHqALYK468eM536o=; b=mtu0HhkbrDecAgaHtI0DenUWT4
	uAFM2EnC7PM6kHgV6UyHzlwDENs0Ia/uMqqB3XSvedWvsteT3URVljimbxlJN9X5p9Cn5f+50/Ulo
	Eq8tsWzWlJNfhFqmptZzRSfkhDow+f5VtWflR6PEtDj1kDyWkX/seA/a5QVfdXKEcQLHJtahwKs0Z
	2oS84d6aKXyy41J241rZyuKd4/rLHetXs52R7/sHmcdoi8DHiH5NXXVn/dZP2B+kcBhWQ3TLZWOOX
	IcrSvtKP/IgtlppVt2Hc3vJwAKvIK9gBd08J4T1eBMnYdrtUQpeK4r/oh9s9a3nm5KQohcfLo3cFX
	cHCRRCNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVky-00000003uNT-0jMb;
	Tue, 29 Dec 2026 11:52:44 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVkx-00000003uNN-1SZy
	for linux-amlogic@lists.infradead.org;
	Tue, 29 Dec 2026 11:52:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C0F8E41331;
	Tue, 29 Dec 2026 11:52:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 598EE1F000D9;
	Tue, 29 Dec 2026 11:52:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798545162;
	bh=/vcV/EJdLrvDAqlvLQXzr5pf5p/az4OWpzkzudxKP3M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MsM2oEAEua5tPLnRfgz57etC3sU2ncH/xpvpXFi7P0m0aLnQPNBWDaqa4OuyvjC9M
	 qrugBR1PMXN6LxE1QmHSHM0QBJvN4kQtKIl7qTAVJj+V7+N8jz1S7BA5QmqtB06oyo
	 qrTPl3xK7EI9veGrA00Ga5MyxmqelJPofzFCLJILPMP3CDhK/Rxxfwptzd7bsu/omf
	 fv1olhjZUIwBt0siHlVaeACWFxicxwRuA6GHvfIhTT4fPFP762W7lSGOYnWEiTKjU4
	 9hI2VjDgJHrtr9s98gWxrGnON5Gsk2BNnQ4sMfoWrHr5cSKpiHTH69MDeDe2lQThDj
	 fnYNjY7fP5xvw==
Message-ID: <sashiko-outbox-291459@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] ASoC: dt-bindings: amlogic,axg-fifo: Add S7 TODDR
To: "Carlo Caione" <ccaione@baylibre.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261229-upstream-s7-audio-asoc-v1-1-b92dba53f52e@baylibre.com>
References: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
 <20261229-upstream-s7-audio-asoc-v1-1-b92dba53f52e@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 11:52:41 +0000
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gZHQtYmluZGluZ3M6IHNv
dW5kOiBhbWxvZ2ljLHM3LXRvZGRyIHVzZXMgaW5jb21wYXRpYmxlCiAgYXhnLXRvZGRyIGZhbGxi
YWNrCi0tCgpjb21taXQgOTc4YmE2NTlhZGYyMjg3YmUzMmZjMmMxOGRmY2ViNjU0NWM0OTY1ZgpB
dXRob3I6IENhcmxvIENhaW9uZSA8Y2NhaW9uZUBiYXlsaWJyZS5jb20+CgpBU29DOiBkdC1iaW5k
aW5nczogYW1sb2dpYyxheGctZmlmbzogQWRkIFM3IFRPRERSCgpUaGlzIGNvbW1pdCBhZGRzIHRo
ZSBhbWxvZ2ljLHM3LXRvZGRyIGNvbXBhdGlibGUgdG8gdGhlIEFtbG9naWMgQVhHCmF1ZGlvIEZJ
Rk8gYmluZGluZywgcGFpcmVkIHdpdGggdGhlIGFtbG9naWMsYXhnLXRvZGRyIGZhbGxiYWNrIGFu
ZCB0aGUKdHdvLXJlc2V0IHJlcXVpcmVtZW50IHNoYXJlZCB3aXRoIEcxMkEgYW5kIFNNMS4KCj4g
ZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9zb3VuZC9hbWxv
Z2ljLGF4Zy1maWZvLnlhbWwgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3Mvc291
bmQvYW1sb2dpYyxheGctZmlmby55YW1sCj4gaW5kZXggYjFiNDhkNjgzMTAxYS4uNjM4YjgyM2Zk
ZmIwOSAxMDA2NDQKPiAtLS0gYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3Mvc291
bmQvYW1sb2dpYyxheGctZmlmby55YW1sCj4gKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVl
L2JpbmRpbmdzL3NvdW5kL2FtbG9naWMsYXhnLWZpZm8ueWFtbAo+IEBAIC0xOCw2ICsxOCw3IEBA
IHByb3BlcnRpZXM6Cj4gICAgICAgIC0gaXRlbXM6Cj4gICAgICAgICAgICAtIGVudW06Cj4gICAg
ICAgICAgICAgICAgLSBhbWxvZ2ljLGcxMmEtdG9kZHIKPiArICAgICAgICAgICAgICAtIGFtbG9n
aWMsczctdG9kZHIKPiAgICAgICAgICAgICAgICAtIGFtbG9naWMsc20xLXRvZGRyCj4gICAgICAg
ICAgICAtIGNvbnN0OiBhbWxvZ2ljLGF4Zy10b2Rkcgo+ICAgICAgICAtIGl0ZW1zOgoKW1NldmVy
aXR5OiBNZWRpdW1dClNob3VsZCBhbWxvZ2ljLHM3LXRvZGRyIHJlcXVpcmUgdGhlIGFtbG9naWMs
YXhnLXRvZGRyIGZhbGxiYWNrIGNvbXBhdGlibGU/CgpBIGtlcm5lbCB3aXRob3V0IGFtbG9naWMs
czctdG9kZHIgc3VwcG9ydCB3aWxsIG1hdGNoIHRoZSBmYWxsYmFjayBpbgpheGdfdG9kZHJfb2Zf
bWF0Y2hbXSBhbmQgYmluZCBheGdfdG9kZHJfbWF0Y2hfZGF0YSBpbnN0ZWFkIG9mIGRlY2xpbmlu
ZyB0bwpiaW5kLiAgQmVjYXVzZSBTNyBUT0REUiBkaWZmZXJzIGluIGl0cyBpbnB1dCBtdXgsIHRo
cmVzaG9sZCB3aWR0aCwgYW5kCkcxMkErIGluaXRpYWxpemF0aW9uIGFuZCByZXNldHMsIHRoZSBB
WEcgcGF0aCB3aWxsIG1pc3Byb2dyYW0gdGhlIGhhcmR3YXJlLgoKRmFsbGJhY2sgY29tcGF0aWJs
ZXMgYXJlIG9ubHkgZm9yIGRldmljZXMgdGhhdCBjYW4gb3BlcmF0ZSB1bmRlciB0aGUKZmFsbGJh
Y2sgcHJvZ3JhbW1pbmcgaW50ZXJmYWNlLCBub3QgdG8gc2F0aXNmeSBhIGRyaXZlciBsb29rdXAu
ICBTaW5jZQphbWxvZ2ljLHM3LXRvZGRyIGlzIG5ldywgY291bGQgaXQgYmUgZGVjbGFyZWQgc3Rh
bmRhbG9uZSBhbmQgbWF0Y2hlZApkaXJlY3RseSBpbiBheGdfY2FyZF9jcHVfaXNfY2FwdHVyZV9m
ZSgpIGluIHNvdW5kL3NvYy9tZXNvbi9heGctY2FyZC5jPwoKLS0gClNhc2hpa28gQUkgcmV2aWV3
IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIyOS11cHN0cmVhbS1zNy1h
dWRpby1hc29jLXYxLTAtYjkyZGJhNTNmNTJlQGJheWxpYnJlLmNvbT9wYXJ0PTEKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFp
bGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
