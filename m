Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3009F606A31F
	for <linux-amlogic@archiver.kernel.org>; Mon,  7 Dec 2026 10:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u/YtvzcJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtlquNdo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LUNS4qeuS9dTjYbUNyRwVkRcLfqG+xe2rAFEK1GeBg0=; b=u/YtvzcJzQZjMFGOM84LyprbGv
	HtEwJQIutAGYxO4fvp8ctQfWmOc+Y3WzYyefFWjtxhRyWhrVDSOwv0+NbgipxlvRR5RWjLU9R5qp6
	n+l+DDJJxwnl7Iz17TmKyKJCsiiwACbB2gAsqTRr3u8VIhhI5mu2Upq0yp3KgwHaRdQA+BkfS85GO
	S2OpIu1LtEzAQprd64MuEU1Pa54b0HSFV7VBhEtHg6dob3rp+TA+dsAHOmPXnufBLMeLTjcrJnUb2
	E5m2Zgq7lhLCedSjdXDzISvxQaUFa0NwHTgBQJe4rqd6MQrkdXDxMB/bPafPZxNRBF99nixB/X9AR
	jCQN71LA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVWj-00000005AzO-27bU;
	Mon, 07 Dec 2026 10:00:57 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVWi-00000005Ayz-1aLY
	for linux-amlogic@lists.infradead.org;
	Mon, 07 Dec 2026 10:00:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CE10361F0B;
	Mon,  7 Dec 2026 10:00:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4433D1F00936;
	Mon,  7 Dec 2026 10:00:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796637655;
	bh=QCE27JP77H6UVz6w399seKhDJfzH14GHeZaeilQN7t0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QtlquNdoFFPWRtkAtAWxZzDEwo6GKPcNgJpe/dYzLlLA62a7dDaDkOtSUl0EN3WTQ
	 lUrJ4mF/gvR8qjYLGcDwMc+0r04xblgxCRENzVWpDQxCENmleKIDQoQQARpMbSMH7a
	 rTblRfpAVsPRzxPIa0xhICEOXZWdXx8TuLeA7OmHHQw3bAQnchr9epTmEdgIx1g4Gg
	 R2UCkwnEmza9vnzZ1lQCRpI7L59nDGcrDVNoyVOUtTqnhciH00/0h/0/AkVqiQf8fa
	 24IlmpggfAKLkRndqUEHAmiyYzKJF8Qc8ecSlGoDUQPmCN4eTyISjER7VASG/+skqo
	 hcZVEnS95cIiQ==
Message-ID: <sashiko-outbox-253750@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v4 1/2] dt-bindings: media: meson6-ir: Add
 Amlogic A9 IR compatible
To: "Xianwei Zhao" <xianwei.zhao@amlogic.com>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, media-ci@linuxtv.org
In-Reply-To: <20261207-a9-ir-v4-1-59697b0e7109@amlogic.com>
References: <20261207-a9-ir-v4-0-59697b0e7109@amlogic.com>
 <20261207-a9-ir-v4-1-59697b0e7109@amlogic.com>
Date: Mon, 07 Dec 2026 10:00:54 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGR0LWJpbmRpbmdzOiBt
ZWRpYTogbWVzb242LWlyOiBtaXNzaW5nIHBvd2VyLWRvbWFpbnMgZm9yCiAgYW1sb2dpYyxhOS1p
cgotIFtNZWRpdW1dIGR0LWJpbmRpbmdzOiBtZWRpYTogbWVzb242LWlyOiBtaXNzaW5nIGNsb2Nr
cyBwcm9wZXJ0eSBmb3IKICBhbWxvZ2ljLGE5LWlyCi0tCgpjb21taXQgNjZjZmQ3YjJmODllMDRj
MzY1ZTg4MzgxOGUzNGU1NTk2ZTAwMWM2OQpBdXRob3I6IFhpYW53ZWkgWmhhbyA8eGlhbndlaS56
aGFvQGFtbG9naWMuY29tPgoKZHQtYmluZGluZ3M6IG1lZGlhOiBtZXNvbjYtaXI6IEFkZCBBbWxv
Z2ljIEE5IElSIGNvbXBhdGlibGUKClRoaXMgY29tbWl0IGFkZHMgdGhlIGFtbG9naWMsYTktaXIg
Y29tcGF0aWJsZSBzdHJpbmcgd2l0aAphbWxvZ2ljLG1lc29uLXM0LWlyIGFzIGEgZmFsbGJhY2sg
dG8gdGhlIE1lc29uIElSIERUIGJpbmRpbmcuCgo+IGRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9u
L2RldmljZXRyZWUvYmluZGluZ3MvbWVkaWEvYW1sb2dpYyxtZXNvbjYtaXIueWFtbCBiL0RvY3Vt
ZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9tZWRpYS9hbWxvZ2ljLG1lc29uNi1pci55YW1s
Cj4gaW5kZXggMGY5NWZlOGRkOWFjNy4uZGI5Mzg3ZTQzZWZmMSAxMDA2NDQKPiAtLS0gYS9Eb2N1
bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvbWVkaWEvYW1sb2dpYyxtZXNvbjYtaXIueWFt
bAo+ICsrKyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9tZWRpYS9hbWxvZ2lj
LG1lc29uNi1pci55YW1sCj4gQEAgLTIzLDYgKzIzLDEwIEBAIHByb3BlcnRpZXM6Cj4gICAgICAg
IC0gaXRlbXM6Cj4gICAgICAgICAgICAtIGNvbnN0OiBhbWxvZ2ljLG1lc29uLWd4LWlyCj4gICAg
ICAgICAgICAtIGNvbnN0OiBhbWxvZ2ljLG1lc29uLWd4YmItaXIKPiArICAgICAgLSBpdGVtczoK
PiArICAgICAgICAgIC0gZW51bToKPiArICAgICAgICAgICAgICAtIGFtbG9naWMsYTktaXIKPiAr
ICAgICAgICAgIC0gY29uc3Q6IGFtbG9naWMsbWVzb24tczQtaXIKCltTZXZlcml0eTogTWVkaXVt
XQpTaG91bGQgdGhpcyBiaW5kaW5nIGFsc28gZGVjbGFyZSBwb3dlci1kb21haW5zIGZvciBhbWxv
Z2ljLGE5LWlyPwoKVGhpcyBzY2hlbWEgc2V0cyB1bmV2YWx1YXRlZFByb3BlcnRpZXM6IGZhbHNl
LCB3aGljaCByZWplY3RzIHBvd2VyLWRvbWFpbnMKaW4gQTkgRFQgbm9kZXMuICBJbiBkcml2ZXJz
L3BtZG9tYWluL2FtbG9naWMvbWVzb24tc2VjdXJlLXB3cmMuYywKYTlfcHdyY19kb21haW5zW10g
cmVnaXN0ZXJzIFNFQ19QRChBOV9BT19JUiwgMCkgd2l0aG91dApHRU5QRF9GTEFHX0FMV0FZU19P
TiAoZXhwb3NlZCBhcyBQV1JDX0E5X0FPX0lSX0lEKS4KCk9uY2UgYW1sb2dpYyxhOS1wd3JjIGlz
IGluc3RhbnRpYXRlZCBpbiB0aGUgQTkgZGV2aWNldHJlZSwKZ2VucGRfcG93ZXJfb2ZmX3VudXNl
ZCgpIHdpbGwgcG93ZXIgb2ZmIEE5X0FPX0lSIHVubGVzcyB0aGUgSVIgbm9kZSBjbGFpbXMKaXQs
IGxlYXZpbmcgbWVzb24taXIgYWNjZXNzaW5nIGEgcG93ZXJlZC1vZmYgYmxvY2suICBEZWNsYXJp
bmcgcG93ZXItZG9tYWlucwoobWF4SXRlbXM6IDEsIGFmdGVyIGludGVycnVwdHMpIGxldHMgQTkg
bm9kZXMgYXR0YWNoIFBXUkNfQTlfQU9fSVJfSUQgbm93LgoKW1NldmVyaXR5OiBNZWRpdW1dCkRv
ZXMgYW1sb2dpYyxhOS1pciBhbHNvIG5lZWQgYSBjbG9ja3MgcHJvcGVydHkgaW4gdGhpcyBzY2hl
bWE/CgpCZWNhdXNlIHVuZXZhbHVhdGVkUHJvcGVydGllczogZmFsc2UgcmVqZWN0cyBjbG9ja3Ms
IEE5IERUIG5vZGVzIGNhbm5vdApyZWZlcmVuY2UgQ0xLSURfQU9fU1lTX0lSX0NUUkwuICBVbmxp
a2UgczRfaXJfY3RybCBpbiBzNC1wZXJpcGhlcmFscy5jCih3aGljaCBzZXRzIENMS19JR05PUkVf
VU5VU0VEKSwgZHJpdmVycy9jbGsvbWVzb24vYTktYW9jbGsuYyByZWdpc3RlcnMKYTlfYW9fc3lz
X2lyX2N0cmwgd2l0aCBmbGFncyAwIHZpYSBBOV9BT19QQ0xLKGlyX2N0cmwsIDIwLCAwKS4KCk9u
Y2UgYW1sb2dpYyxhOS1hb2Nsa2MgaXMgaW5zdGFudGlhdGVkIGluIHRoZSBBOSBkZXZpY2V0cmVl
LApjbGtfZGlzYWJsZV91bnVzZWQoKSB3aWxsIGdhdGUgb2ZmIHRoZSBJUiBidXMgY2xvY2sgYmVj
YXVzZSBtZXNvbi1pciBuZXZlcgpyZXF1ZXN0cyBpdCwgY2F1c2luZyBNTUlPIGFjY2Vzc2VzIHRv
IGFuIHVuY2xvY2tlZCBwZXJpcGhlcmFsLiAgRGVjbGFyaW5nCmNsb2NrcyAobWF4SXRlbXM6IDEs
IGJldHdlZW4gcmVnIGFuZCBpbnRlcnJ1cHRzKSBsZXRzIEE5IG5vZGVzIGRlc2NyaWJlIGl0LgoK
LS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8y
MDI2MTIwNy1hOS1pci12NC0wLTU5Njk3YjBlNzEwOUBhbWxvZ2ljLmNvbT9wYXJ0PTEKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMg
bWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlz
dHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
