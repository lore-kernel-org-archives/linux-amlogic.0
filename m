Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E681606A31D
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 00:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vyTrERx1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=t/irW3jE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zDx5XKDQFHqRm5QUtfEq59PNUgzt3u/gi9zHLM16Zyc=; b=vyTrERx1FaPWyKR6ovQQxztLnE
	01CgTySTsYZrL/kHKG+L2c6qc3WJEceOPC6PpHSmkj71+KaUjlKipp4lkWBS9pyQjxPruuiZ4PKDb
	hMDK8il2qiUNQJ/lSJfxUu9D3hk6sK6u3EepgvHTXZSFsdZVBPyCXBHhGP3QBkSpCZ6k714Kbt22Y
	5tfpknwlt9iwc62T3bZau4wkBcMlal8qKievU1SiJWPLFoLsF29oa8aWK9ZcyaQIT29kCEXXrgWpd
	yJNpH7NARM0K3Mf66DjCOndwn1aDXYih1OrIN7kU+8E2bkkdnNm4nl1+NZa77E1fzYpWZXpivkd9L
	MFJIfsLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXBD-00000003lTU-1Hmq;
	Sun, 13 Dec 2026 00:11:07 +0000
Received: from mail-yw1-x1131.google.com ([2607:f8b0:4864:20::1131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXB8-00000003lSP-2vtm
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 00:11:05 +0000
Received: by mail-yw1-x1131.google.com with SMTP id 00721157ae682-8b4d5e645d1so13216937b3.1
        for <linux-amlogic@lists.infradead.org>; Sat, 12 Dec 2026 16:11:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797120661; cv=none;
        d=google.com; s=arc-20260327;
        b=RnIkHsJvh5hdZ92IFEif8qUnzREN/xNagKvIo0MofmNN753l5wIVOVCc2affShQyvl
         Sr28l8KuH4fTBHrmcx+LvmhsTzrNTOwwtnD0FQDHApTbEaBOxPPf1Me3iyVGm/6fowWi
         wfz/1jXXgtwtnRCFSMamYIfJ0sP8TSihISkCG3n81zOcq2Z9nm+Y2AHrK/tscOQC5V7H
         WEoFIbVV5aIEV/D+x+C1hxn2K92lC+StdxNJoRMpz46e9XiOyS1ukBJbK6+CNLLXEsfM
         Wn2PlRCavDgw/t2ggv72kbW+nj1TVRh7pzlYzmIgY6TloDfl0piX8rmGnQj9VFUfL+BL
         UooQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I7OpKlg2KEjizT33XRCqMYtbTEbDZJ+7RTD9pEPm3gc=;
        fh=QvzU7+YOY102K9Iq04/Ud0621WgS6khePpByx2tiFxM=;
        b=fmkmg4xJ2IYsM7+0qM8ur7wyjkM1+uenOwcr7Dgg3vQjIxYCaJx0Vy0RlSgVLXm/zV
         UFGNFUPHEgjp+69fGvti7gI3vglqAHnQPQprIlVe3Q2lwDw68pNE9w5Ckd4FCP2az6gm
         BYCnkG+liU6ABJ+HRReojri/f/IfCodnIL+LyIIlI8/Om6Um9F7wPAdpbPbO18kyYEYz
         WzWMwVppEXBIisrAyhC5WjVmujxpI09vId6lHH07lKaqOWruBzF1FJnCerwGeo2oWSKQ
         JtJ1Z0ukAyfVbwFC/SHL7JlCRO90zEZc3TnzQ7cIBGa3XpmiUvN+lPZHik1fjEPp7v6d
         c1Yg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797120661; x=1797725461; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I7OpKlg2KEjizT33XRCqMYtbTEbDZJ+7RTD9pEPm3gc=;
        b=t/irW3jEbZJQ2u3Cw7+wLmSimQ+XEDP7ZM2sqwz4BvTvyxbWOR7AKqrarcLlo+ndAF
         9txf+b3YzmCulP1aevxcZlf9kK+siEMQ6S3K9klupwucKAu72a91edcq7C+heqDx+M5F
         UK4U7+Fi79yk1DuWFl5zq8dW1ui/YvheLvNh7Xr+XfuhtSDOipbg9IqUihz+IpUWfPLy
         T4eurTgVMfudJPOVLDwXlwrjJvnn8IICsrnPjDbDlNSnDWCSAWhp9Hp/VPpHffnHB7mm
         W53OfwJfAi/X3xnCWhXlbpxXfFty2fnZPAiT8eCxZAQyIh7wt54Y5gQLz3ka6/pJLJcv
         M0qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120661; x=1797725461;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I7OpKlg2KEjizT33XRCqMYtbTEbDZJ+7RTD9pEPm3gc=;
        b=QNSHLG6uiu7jqMssRDLZUXFx8hcTKp0uAAmB4xBactvDiOBlvi/M9cqkta0OzibsdV
         GCKUgOUssA4QtR+L9G3MVDHUvJAsrxIqm6YhqLIEHyVO/2uZex12FHB9rr9ZA6m5meLc
         pCacmNtN2omUU9DQIvow0H0HSg74Ql4DxgJX7BEmJLPiNyeX9F8AuYvfqcCbQVQd794T
         QFAn+zOVl2iuisGOnxjCgTqMt1QPwzbbeIgUGOXmjT1UQN7vKgNeo53WZWjkt8lfRCEp
         prRVKxr7WlAw1DxlnSGdH43HKVAD6lRWHZ4u7FEYTANwcVMsl7HSMsDaS6x2K9N9dpUr
         76lg==
X-Forwarded-Encrypted: i=1; AL+hErE+PKn6Ufbh6jqmy+YHgO9f2NAYHZR4sVMHOHY+m3LOx0+aTzKoK0f50ATDeLffZEQDAKmvQaiV6fwdwW/8@lists.infradead.org
X-Gm-Message-State: AB4q+uHeTly1CkKOPgvViQ7Xh1t8PoI6DKhcVtkVKbf4UA7QSn3JQO+p
	Ddn8VS0oIpkFIfXF+5Xhco5GeGokBZcI2lH15v2ycQH3rGYFwkUNsAHWmicC76D0BK83t3LRzbq
	/UKmiNM5jW0XYIjep3AprgP5aQW7urQM=
X-Gm-Gg: AZFdTZdFUDHK+YGFAyZc7POAhSwLrnW1hQbJhcVz7pjCKoXcAPmgatmb6MGR6i2izuR
	Ad4jBf4Tuh8gnMHmVrgJIHpk288Q2XTORV7iaXf04zK4Nu5n/U4cRGYCxeTyb48aNgw/lqufftP
	dlsIBDL5F/n5d6qmQgDWJQ4YtDvecCxt0gnOfJ5+WWokZDh3EOtxNvxqeuvlFLDUuUm8RUwTqVi
	7HynXhJUW4VDsTrGY72TsoBzsQNAHX8hGxCG3+zsYav4Uy8BknuCIGSGEu0IcsbLAZv5/9iiCfJ
	avx/vSq/w1wKd2sSJRI0vLCRMLv0M6ejQiEgfrG95zTLsk17THYqfKbFNWnvXiU9SoJ3GgLYkPT
	V/v3m5crb14+EtlYtfeio64iZROsJnn5Ak9r/JoRorJTuG1AoZfgURFv2yTYpmIcDRb3lbQ==
X-Received: by 2002:a05:690c:6d81:b0:8b1:368b:391f with SMTP id
 00721157ae682-8b772760955mr11136917b3.61.1797120660667; Sat, 12 Dec 2026
 16:11:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr> <20261201-meson-drm-create-hdmitx-phy-v6-5-5ccdf57a6cf5@aliel.fr>
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-5-5ccdf57a6cf5@aliel.fr>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 13 Dec 2026 01:10:50 +0100
X-Gm-Features: Aa3M54pH6cKjaepHrXYnZrWUbFekFUpT-h89r_ytCVZsFn7RqKchrjKqAjqiEbQ
Message-ID: <CAFBinCD0DrA_pb8gGDSdNKDHDbXfUYG1eo0Si70pdFY7tfbaoQ@mail.gmail.com>
Subject: Re: [PATCH v6 05/13] phy: amlogic: meson-hdmi-tx: Add GXBB, GXL, GXM
 and G12A support
To: linux-kernel-dev@aliel.fr
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org, 
	dri-devel@lists.freedesktop.org, linux-pm@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_161103_723841_AFBBE078 
X-CRM114-Status: GOOD (  17.31  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgUm9uYWxkLAoKdGhhbmtzIGZvciB5b3VyIGdyZWF0IHdvcmshCgpPbiBUdWUsIERlYyAxLCAy
MDI2IGF0IDk6MTPigK9QTSBSb25hbGQgQ2xhdmVhdSB2aWEgQjQgUmVsYXkKPGRldm51bGwrbGlu
dXgta2VybmVsLWRldi5hbGllbC5mckBrZXJuZWwub3JnPiB3cm90ZToKPgo+IEZyb206IFJvbmFs
ZCBDbGF2ZWF1IDxsaW51eC1rZXJuZWwtZGV2QGFsaWVsLmZyPgo+Cj4gRXh0ZW5kIHRoZSBNZXNv
bjggSERNSSBUWCBQSFkgZHJpdmVyIGZvciB0aGUgSERNSSBUWCBQSFkgZm91bmQgb24KPiBBbWxv
Z2ljIEdYQkIsIEdYTCwgR1hNIGFuZCBHMTJBIFNvQ3MuIFRoZSBQSFkgaXMgY29udHJvbGxlZCB0
aHJvdWdoCj4gdGhlIEhISV9IRE1JX1BIWV9DTlRMMC4uNSByZWdpc3RlcnMgb2YgdGhlIHNhbWUg
SEhJIHN5c3RlbSBjb250cm9sbGVyLAo+IGJ1dCBkaWZmZXJzIGluIHRoZSBhbmFsb2cgc2V0dGlu
Z3MsIGluIHRoZSBDTlRMMSBlbmFibGUgYml0cwo+IChGSUZPIGVuYWJsZSBhbmQgRklGTyB3cml0
ZSBlbmFibGUgb24gR1hCQiBhbmQgbmV3ZXIpIGFuZCBpbiB0aGUKPiBwcmVzZW5jZSBvZiBDTlRM
MyB0byBDTlRMNS4gT24gTWVzb244LCB0aGUgUEhZIG5vZGUgaXMgYSBjaGlsZCBvZiB0aGUKPiBI
SEkgc3lzY29uLCBzbyB0aGUgcmVnbWFwIGlzIHN0aWxsIG9idGFpbmVkIGZyb20gdGhlIHBhcmVu
dCBzeXNjb24uCj4gR1hCQiwgR1hMLCBHWE0gYW5kIEcxMkEgYXJlIGluc3RlYWQgcHJvYmVkIGFz
IGF1eGlsaWFyeSBkZXZpY2VzCj4gY3JlYXRlZCBieSB0aGUgbWVzb24tZ3gtaGhpLXN5c2N0cmwg
ZHJpdmVyLgo+Cj4gVG8gc3VwcG9ydCB0aGlzLCBtb3ZlIHRoZSBNZXNvbjggaGFyZGNvZGVkIHZh
bHVlcyBpbnRvIHBlci1Tb0MgbWF0Y2gKPiBkYXRhIChyZWdpc3RlciBpbml0IHZhbHVlcywgcmF0
ZSB0YWJsZSBhbmQgbWF4aW11bSBUTURTIGNoYXJhY3Rlcgo+IHJhdGUpLiBUaGUgVE1EUyBjbG9j
ayBpcyBub3cgb25seSByZXF1ZXN0ZWQgb24gTWVzb244LCB0aGUgb25seSBTb0MKPiB3aGVyZSBp
dCBpcyBuZWVkZWQuCkEgd2hpbGUgYmFjayBOZWlsIGhhcyBzaGFyZWQgYSBkaWFncmFtIHdpdGgg
bWUgd2hpY2ggZXhwbGFpbnMgdGhlCndob2xlIHZpZGVvIGNsb2NrIGhpZXJhcmNoeS4gSSdtIG5v
dCBzdXJlIGlmIEkgY2FuIHNoYXJlIGl0LCBidXQgaW4gbXkKd29yZHM6Ci0gSERNSSBQTEwgaXMg
dGhlIHJvb3Qgb2YgYWxsIGNsb2NrcyByZWxldmFudCBmb3IgdmlkZW8gc2lnbmFscwotIHRoZSBI
RE1JIHBpeGVsIGNsb2NrIGlzIGRlcml2ZWQgZnJvbSBpdCAodmlhIE9EMSwgT0QyLCBPRDMsIFZJ
RF9QTEwsClZDTEssIC4uLikKLSBFTkNQIEhETUkgZmVlZHMgdmlkZW8gZGF0YSB0byB0aGUgSERN
SSBjb250cm9sbGVyCi0gSERNSSBjb250cm9sbGVyIGNyZWF0ZXMgVE1EUyBwYWNrZXRzCi0gYXQg
dGhlIHNhbWUgdGltZSBIRE1JIFBMTCBPRDIgaXMgdGhlIFRNRFMgY2xvY2sgd2hpY2ggZmVlZHMg
dGhlIEhETUkgUEhZCi0gSERNSSBQSFkgcmVjZWl2ZXMgdGhlIFRNRFMgcGFja2V0cyBmcm9tIHRo
ZSBIRE1JIGNvbnRyb2xsZXIgYW5kCnNlbmRzIGl0IG91dCBvdmVyIHRoZSB3aXJlCgpTbyBteSB1
bmRlcnN0YW5kaW5nIGlzIHRoYXQgSERNSSBQSFkncyBUTURTIGlucHV0IGlzIHN0aWxsIHByZXNl
bnQgb24KdGhlIG5ld2VyIFNvQ3MuClRoYXQgZG9lc24ndCBtZWFuIHRoYXQgd2UgaGF2ZSB0byB1
c2UgaXQgYXQgYWxsOiBldmVuIG9uIE1lc29uOC84Yi84bTIKd2UgY2FuIG9taXQgcmVxdWVzdGlu
Zy9lbmFibGluZyBpdCBzaW5jZSBpdCdzIGltcGxpY2l0bHkgcmVxdWVzdGVkIGFuZAplbmFibGVk
IHRocm91Z2ggdGhlIEhETUkgcGl4ZWwgY2xvY2sgdHJlZS4KCgpCZXN0IHJlZ2FyZHMsCk1hcnRp
bgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgt
YW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0
dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
