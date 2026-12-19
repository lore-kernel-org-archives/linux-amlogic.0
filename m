Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5446B606A32F
	for <linux-amlogic@archiver.kernel.org>; Sat, 19 Dec 2026 11:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dZTp0l0v;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hb+etFPn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l1yW8dh3xBpnJBBMTP5rpxVrD05mQ21dlov6GND882g=; b=dZTp0l0vKw4/pzVzTwpljL1Eok
	BFA0a0rqwWA+PHg9EMl8raqKbrwrd2eFXDSF4sOiene8QRcvcI3IykCffIG1+KxnNIq46Gq9dAqP6
	k9aDmK1z1L7+J8lVjNxswe4fTUfG0vrQXLAcwf6jqPRZ8Xk/oXSq7VR/i6B4q1N/fuq2U4kJln6L/
	zyhOjsD1Eudje7g/T98Qsu7jdOZ66vWG0Re8ma5LroJkK1oWS/gAEGo0j3tMGqzSQZr3CxgiMqPoK
	n/OHLpudTHEeJfjA2y3HVShS1EKL9eY3A9gk1E6fzHT3ox4chKAWN5qMjzqaTzmUuckxV2fPTIBMQ
	KbmNu3ew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesGX-00000004eJ8-0Gmz;
	Sat, 19 Dec 2026 11:06:17 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesGV-00000004eIn-39Se
	for linux-amlogic@lists.infradead.org;
	Sat, 19 Dec 2026 11:06:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 37D3060D71;
	Sat, 19 Dec 2026 11:06:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A43BD1F000D9;
	Sat, 19 Dec 2026 11:06:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797678374;
	bh=TMFjMJf9KWUN5kxhP/pIyJw53AU0s8NqX5x4O+bJ+9o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hb+etFPnFPe2PhHgsOx6sBm4SW16wNU2ZyDx8Pl2igEsyragichJbhmdF7Sp4l253
	 Q7oYr8LzKsxKMeT4E2Z8ZMzLcuextTYom+XN6XYu7SLlWI6VBitumokqRddYelEckB
	 vFDv49pWcXUIOeylPMialT4Z6+NWQcMCAE3GyKba0k+Lz410dgIAzQgPBpwUD/SLc8
	 vADcwbAwASNHFV4cPuz9vl+53rWsodJecTtxndX10z6sqJxS6IsmIghEkmp4GZXRJ3
	 h48zU/n8uyb4VMCMqyr+kB2WT/dP/VMKfOg6XQcgqEO3KmuJFAGjpiPbfBwamAXk2Q
	 TnqWIfpLAYLEA==
Message-ID: <sashiko-outbox-279372@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: reset: amlogic,meson-reset: Add SC2
To: "Mayank Raut" <msingh2127@gmail.com>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261219-sc2-reset-v1-1-74419932c585@gmail.com>
References: <20261219-sc2-reset-v1-0-74419932c585@gmail.com>
 <20261219-sc2-reset-v1-1-74419932c585@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 11:06:14 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGR0LWJpbmRpbmdzOiBy
ZXNldDogU0MyIGNvbXBhdGlibGUgb21pdHMKICBhbWxvZ2ljLG1lc29uLXM0LXJlc2V0IGZhbGxi
YWNrCi0gW0xvd10gZHQtYmluZGluZ3M6IHJlc2V0OiBTQzIgY29tcGF0aWJsZSB1c2VzIGxlZ2Fj
eSBtZXNvbi0gaW5maXgKLS0KCmNvbW1pdCAwMzU1ZWI1OTY2MjAxMTQ4NWUwNTI1N2I3MzI5NzYy
MzY2NDcyYTQyCkF1dGhvcjogTWF5YW5rIFJhdXQgPG1zaW5naDIxMjdAZ21haWwuY29tPgoKZHQt
YmluZGluZ3M6IHJlc2V0OiBhbWxvZ2ljLG1lc29uLXJlc2V0OiBBZGQgU0MyCgpUaGlzIGNvbW1p
dCBhZGRzIGEgY29tcGF0aWJsZSBzdHJpbmcgZm9yIHRoZSBBbWxvZ2ljIFNDMiAoUzkwNVg0KSBT
b0MKcmVzZXQgY29udHJvbGxlciB0byB0aGUgQW1sb2dpYyBNZXNvbiByZXNldCBjb250cm9sbGVy
IGJpbmRpbmcuCgo+IGRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGlu
Z3MvcmVzZXQvYW1sb2dpYyxtZXNvbi1yZXNldC55YW1sIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0
cmVlL2JpbmRpbmdzL3Jlc2V0L2FtbG9naWMsbWVzb24tcmVzZXQueWFtbAo+IGluZGV4IDE1MGU5
NWMwZDliZWQuLjZiOGUzNmRmYmFmMzQgMTAwNjQ0Cj4gLS0tIGEvRG9jdW1lbnRhdGlvbi9kZXZp
Y2V0cmVlL2JpbmRpbmdzL3Jlc2V0L2FtbG9naWMsbWVzb24tcmVzZXQueWFtbAo+ICsrKyBiL0Rv
Y3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9yZXNldC9hbWxvZ2ljLG1lc29uLXJlc2V0
LnlhbWwKPiBAQCAtMTksNiArMTksNyBAQCBwcm9wZXJ0aWVzOgo+ICAgICAgICAgICAgLSBhbWxv
Z2ljLG1lc29uLWF4Zy1yZXNldCAjIFJlc2V0IENvbnRyb2xsZXIgb24gQVhHIGFuZCBjb21wYXRp
YmxlIFNvQ3MKPiAgICAgICAgICAgIC0gYW1sb2dpYyxtZXNvbi1hMS1yZXNldCAjIFJlc2V0IENv
bnRyb2xsZXIgb24gQTEgYW5kIGNvbXBhdGlibGUgU29Dcwo+ICAgICAgICAgICAgLSBhbWxvZ2lj
LG1lc29uLXM0LXJlc2V0ICMgUmVzZXQgQ29udHJvbGxlciBvbiBTNCBhbmQgY29tcGF0aWJsZSBT
b0NzCj4gKyAgICAgICAgICAtIGFtbG9naWMsbWVzb24tc2MyLXJlc2V0ICMgUmVzZXQgQ29udHJv
bGxlciBvbiBTQzIgYW5kIGNvbXBhdGlibGUgU29Dcwo+ICAgICAgICAgICAgLSBhbWxvZ2ljLGMz
LXJlc2V0ICMgUmVzZXQgQ29udHJvbGxlciBvbiBDMyBhbmQgY29tcGF0aWJsZSBTb0NzCj4gICAg
ICAgICAgICAtIGFtbG9naWMsdDctcmVzZXQKPiAgICAgICAgLSBpdGVtczoKCltTZXZlcml0eTog
TWVkaXVtXQpTaG91bGQgdGhlIFNDMiBjb21wYXRpYmxlIGJlIHBsYWNlZCB1bmRlciB0aGUgaXRl
bXMgZmFsbGJhY2sgYnJhbmNoIHdpdGgKYW1sb2dpYyxtZXNvbi1zNC1yZXNldCBpbnN0ZWFkIG9m
IHRoZSBzdGFuZGFsb25lIGVudW0/CgpTaW5jZSBTQzIgc2hhcmVzIHRoZSBTNCByZWdpc3RlciBs
YXlvdXQsIGtlZXBpbmcgaXQgc3RhbmRhbG9uZSBmb3JiaWRzCmFtbG9naWMsbWVzb24tczQtcmVz
ZXQgYXMgYSBmYWxsYmFjaywgYnJlYWtpbmcgY29tcGF0aWJpbGl0eSB3aXRoCmV4aXN0aW5nIGtl
cm5lbHMgYW5kIHJlcXVpcmluZyBhbiBleHRyYSBlbnRyeSBpbiByZXNldC1tZXNvbi5jLiAgVGhl
Cml0ZW1zIGJyYW5jaCBhbHJlYWR5IHBhaXJzIGFtbG9naWMsYTQtcmVzZXQgYW5kIGFtbG9naWMs
YTUtcmVzZXQgd2l0aCBpdC4KCltTZXZlcml0eTogTG93XQpDb3VsZCB0aGlzIGNvbXBhdGlibGUg
b21pdCB0aGUgbGVnYWN5IG1lc29uLSBpbmZpeCBhbmQgdXNlCmFtbG9naWMsc2MyLXJlc2V0IGlu
c3RlYWQ/CgpOZXdlciBBbWxvZ2ljIGNvbXBhdGlibGVzIGluIHRoaXMgYmluZGluZyAoYW1sb2dp
YyxjMy1yZXNldCwKYW1sb2dpYyx0Ny1yZXNldCwgYW1sb2dpYyxhNC1yZXNldCwgYW1sb2dpYyxh
NS1yZXNldCkgYW5kIGFjcm9zcyBvdGhlcgpBbWxvZ2ljIGJpbmRpbmdzIGRyb3AgdGhlIG1lc29u
LSBwcmVmaXgsIGFuZCBjb21wYXRpYmxlIHN0cmluZ3MgY2Fubm90CmJlIHJlbmFtZWQgb25jZSBt
ZXJnZWQgYXMgQUJJLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5k
ZXYvIy9wYXRjaHNldC8yMDI2MTIxOS1zYzItcmVzZXQtdjEtMC03NDQxOTkzMmM1ODVAZ21haWwu
Y29tP3BhcnQ9MQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRl
YWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgt
YW1sb2dpYwo=
