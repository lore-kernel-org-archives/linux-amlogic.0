Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4453F606A337
	for <linux-amlogic@archiver.kernel.org>; Tue,  1 Dec 2026 03:22:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AgIko0Ag;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HD7VFos2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/e2omr1ZShH/nyfDOVQmgvm2VSMDiL0MzRxRiqdNYIU=; b=AgIko0AgJUFG8vFd1pWTzDz3mD
	Vv7KJlL1ZtPvwhlPaj7qt52Cq83OCo5to368UC8F1J+fCIIX91vBOwS6XVxWSdQcKrWyKlSyEMJt2
	RMU7L74Q2ZlM0exGZtIKOIQxHccMK+XjbGJWaPe1ZNkXdHhIqurrxWSogHgKWW+6vxpIj6YcUSYjd
	xt+atacJmcSOXCkVR3pTPN9bLM91aVoW6UWi0Sn9Qq1iypMOzvZJ9FHD6+q/Y6KlOh35QsemRG7hB
	JhqkqIcCZcWXsZCnOIivupKhCH/P7m+DQurrT3bL6qFvMPU4C+Wra7buQjb5MOLRyhFPQAfYMZXXP
	S951EGjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYERf-00000006Rao-1QP9;
	Tue, 01 Dec 2026 03:22:19 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYERd-00000006RaD-2Eoy
	for linux-amlogic@lists.infradead.org;
	Tue, 01 Dec 2026 03:22:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DD98A6110E;
	Tue,  1 Dec 2026 03:22:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 310661F00893;
	Tue,  1 Dec 2026 03:22:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796095336;
	bh=ZtjD4i7ilPNG5l/JPfHdpXCqb4blvJge0VmvqriGFLA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HD7VFos2f0dpPkbwHgh12sbUxAzTWUztNYlN2zYOeSKgOLxpsAXvxFhxRvqOKWLQx
	 s3yMSJGqvmGQk4Rcj8l+FjtZ8nO5+Evu+qRMo/iuBgtfjshBhRrrJM7grnNDxSR+Yt
	 znsjy1WGEVZp8ayEmHLpW1aHbeYosX1gxfv8c0E0D2fyI1fnls/lKQ10xOP4YTfOLx
	 vZj+JGN3pr1n+9npFRev0U2KRaJbSIeM0MNbO+3S+2EwA6ywQ2wge16sfEGq9c3nWp
	 eN9SY1cqTJBbQvnz63remInoGzx6NwmX8c75L5S5e93Vi+6Yq794xsQRBI7OffKZJf
	 h3iKkGTlJOLdg==
Message-ID: <sashiko-outbox-242422@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 2/2] dt-bindings: clock: meson: Add audio power
 domain for S4 soc
To: "Jiebing Chen" <jiebing.chen@amlogic.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261201-audio_drvier-v9-2-cab2614f3807@amlogic.com>
References: <20261201-audio_drvier-v9-0-cab2614f3807@amlogic.com>
 <20261201-audio_drvier-v9-2-cab2614f3807@amlogic.com>
Date: Tue, 01 Dec 2026 03:22:15 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IGNsb2Nr
OiBtZXNvbjogY29tbWl0IG1lc3NhZ2Ugb21pdHMgczQtYXVkaW8tY2xrYwogIGNvbXBhdGlibGUK
LS0KCmNvbW1pdCBlNmQ1YzhlNmVlMDY1MDM1YjNkNGEwY2M3YzczMTM0NDBlZTc2ZDIwCkF1dGhv
cjogSmllYmluZyBDaGVuIDxqaWViaW5nLmNoZW5AYW1sb2dpYy5jb20+CgpkdC1iaW5kaW5nczog
Y2xvY2s6IG1lc29uOiBBZGQgYXVkaW8gcG93ZXIgZG9tYWluIGZvciBTNCBzb2MKClRoaXMgY29t
bWl0IGFkZHMgdGhlIGFtbG9naWMsczQtYXVkaW8tY2xrYyBjb21wYXRpYmxlIHN0cmluZyB0byB0
aGUKQW1sb2dpYyBBWEcgYXVkaW8gY2xvY2sgY29udHJvbGxlciBiaW5kaW5nIGFsb25nIHdpdGgg
aXRzICNyZXNldC1jZWxscwphbmQgcG93ZXItZG9tYWlucyByZXF1aXJlbWVudHMuCgo+IGRpZmYg
LS1naXQgYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvY2xvY2svYW1sb2dpYyxh
eGctYXVkaW8tY2xrYy55YW1sIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2Ns
b2NrL2FtbG9naWMsYXhnLWF1ZGlvLWNsa2MueWFtbAo+IGluZGV4IGZkNzk4MmRkNGNlYWIuLjc1
ZGRhZjhkODA5MTcgMTAwNjQ0Cj4gLS0tIGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRp
bmdzL2Nsb2NrL2FtbG9naWMsYXhnLWF1ZGlvLWNsa2MueWFtbAo+ICsrKyBiL0RvY3VtZW50YXRp
b24vZGV2aWNldHJlZS9iaW5kaW5ncy9jbG9jay9hbWxvZ2ljLGF4Zy1hdWRpby1jbGtjLnlhbWwK
PiBAQCAtMjAsNiArMjAsNyBAQCBwcm9wZXJ0aWVzOgo+ICAgICAgZW51bToKPiAgICAgICAgLSBh
bWxvZ2ljLGF4Zy1hdWRpby1jbGtjCj4gICAgICAgIC0gYW1sb2dpYyxnMTJhLWF1ZGlvLWNsa2MK
PiArICAgICAgLSBhbWxvZ2ljLHM0LWF1ZGlvLWNsa2MKPiAgICAgICAgLSBhbWxvZ2ljLHNtMS1h
dWRpby1jbGtjCj4gIAo+ICAgICcjY2xvY2stY2VsbHMnOgo+IEBAIC0xMDAsNiArMTAxLDkgQEAg
cHJvcGVydGllczoKPiAgICByZXNldHM6Cj4gICAgICBkZXNjcmlwdGlvbjogaW50ZXJuYWwgcmVz
ZXQgbGluZQo+ICAKPiArICBwb3dlci1kb21haW5zOgo+ICsgICAgbWF4SXRlbXM6IDEKPiArCj4g
IHJlcXVpcmVkOgo+ICAgIC0gY29tcGF0aWJsZQo+ICAgIC0gJyNjbG9jay1jZWxscycKPiBAQCAt
MTE1LDYgKzExOSw3IEBAIGFsbE9mOgo+ICAgICAgICAgICAgY29udGFpbnM6Cj4gICAgICAgICAg
ICAgIGVudW06Cj4gICAgICAgICAgICAgICAgLSBhbWxvZ2ljLGcxMmEtYXVkaW8tY2xrYwo+ICsg
ICAgICAgICAgICAgIC0gYW1sb2dpYyxzNC1hdWRpby1jbGtjCj4gICAgICAgICAgICAgICAgLSBh
bWxvZ2ljLHNtMS1hdWRpby1jbGtjCj4gICAgICB0aGVuOgo+ICAgICAgICByZXF1aXJlZDoKCltT
ZXZlcml0eTogTG93XQpUaGUgY29tbWl0IHN1YmplY3QgYW5kIG1lc3NhZ2Ugb25seSBkZXNjcmli
ZSBhZGRpbmcgdGhlIGF1ZGlvIHBvd2VyCmRvbWFpbiBmb3IgUzQsIGJ1dCB0aGlzIHBhdGNoIGFs
c28gaW50cm9kdWNlcyB0aGUgYW1sb2dpYyxzNC1hdWRpby1jbGtjCmNvbXBhdGlibGUgc3RyaW5n
IGFuZCBpdHMgI3Jlc2V0LWNlbGxzIHJlcXVpcmVtZW50IHRvIHRoZSBiaW5kaW5nIGZvcgp0aGUg
Zmlyc3QgdGltZS4gIENvdWxkIHRoZSBjb21taXQgc3ViamVjdCBhbmQgY2hhbmdlbG9nIGJlIHVw
ZGF0ZWQgdG8KcmVmbGVjdCB0aGF0IHRoaXMgYWRkcyB0aGUgUzQgYXVkaW8gY2xvY2sgY29udHJv
bGxlciBjb21wYXRpYmxlPwoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlr
by5kZXYvIy9wYXRjaHNldC8yMDI2MTIwMS1hdWRpb19kcnZpZXItdjktMC1jYWIyNjE0ZjM4MDdA
YW1sb2dpYy5jb20/cGFydD0yCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3Rz
LmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1hbWxvZ2ljCg==
