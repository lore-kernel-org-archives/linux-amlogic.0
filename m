Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 976A0606A31A
	for <linux-amlogic@archiver.kernel.org>; Sat, 12 Dec 2026 23:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LSWf9jZj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=KQEwxlxa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qYA3bFfpS33bw6ZiwuMXPs1yPH7QOAHMPuUd0ZYe/dM=; b=LSWf9jZjpeCgd/00vkmy50WRkn
	BbppwZGowMcb6R+IrDApwZIuhIhoBBS0XGnC5NUgfpH4/urXHs503UJf1FREeA10E6I3vvzI/619w
	EQy2nzrBOp9rsVpEhNPv1DQK9nP6wMOejPaBaOR6QpionFYFw8Y25wd8355zYExFQmWK9XURTE+ou
	jlFv1+Tb/vSFsw2Oqad3MJIm/+kCjRfRIOiD1ld6tp2XbXCZuPTUcrLWOqFt9Td4VOH+VSI4GhmaO
	EroFgjvFRBPRd09faYkOn8IKkX515MgPBOmAjas258m3eNLOPDqkH6ulpTfUWtmh8CMMj+3hig5Ji
	fl0t0mJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcWoA-00000003l2b-1pZH;
	Sat, 12 Dec 2026 23:47:18 +0000
Received: from mail-yw1-x1132.google.com ([2607:f8b0:4864:20::1132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcWo7-00000003l1V-3yh2
	for linux-amlogic@lists.infradead.org;
	Sat, 12 Dec 2026 23:47:17 +0000
Received: by mail-yw1-x1132.google.com with SMTP id 00721157ae682-8b76a7ecf59so11116377b3.2
        for <linux-amlogic@lists.infradead.org>; Sat, 12 Dec 2026 15:47:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797119234; cv=none;
        d=google.com; s=arc-20260327;
        b=SSCrfMLALIf2a0Ppy7oFg1pXyYWpn9415XuJOyYaeWZ+OyYMpBkKIyfqXUIBTs1VZI
         PDTS05r/ePdI+4iaxf6nypQho7Z0WPZXDgdhvQy+36KjHN8XpO6uChvF92kQ2oltzazs
         1VeGR5KHwV7uvhy7VG88L+n05lwWBuVR9YvaPxuXO7h9t/85p3PZAROQ7ZsQKwet8A9k
         /FFklerlaEfWGn5/x4GjgIk9eklgfNAkpx2Z3eU75gcSR2a4aWTiX9W7b2CfK5dubp09
         8xgF6xzTToNIVLPDwfqZBbMijT9vocnqivCtPtjKuBLS2bW7HwM0hKAsO/7HVchBb7Yb
         AGkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VCVFPYWf0CxRyJuzGiflJ0Vn/DxnppUDw0U48d2Y4eo=;
        fh=Mx0xoAIi6fQ+Y3sjU6P/Q1fb/OH8r8q/UBbOnpkaQtE=;
        b=ZsZyBunTQulyKVIdGgBB/aUa19QOAtPgQhRvXoHkHcLJyLglh0/pH2JnWxeX4/SQY0
         R2oeGdhu9VHlTZ+G3A4ngAbQl9buspI1jPA9qB+j0wU+V1g8+s1ohIklWjs23ERAk/ap
         biMRVBcRaAIjb7Aw8rDXBQxc1pIQgmg6Sw+Rc0WLjHm87ELBZvKiFmWAJ+bOM8rDxKUB
         AMuRTZtPVyM7f7/Y4NdWr3e/2Ctm40PgNZLoBfo7RuoUbEN5f0HAuvnf3849Ut/t6dMS
         9+a/sSnp+N72unN6XvcElVgRgawMJbjOpLf+Qg1VXGDrlbMIvEn/72b0Q1+vBHJKWpmd
         XFhQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797119234; x=1797724034; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VCVFPYWf0CxRyJuzGiflJ0Vn/DxnppUDw0U48d2Y4eo=;
        b=KQEwxlxaINzCZgFdhtAe0Z+Nc/02xVhMSpioZuY91+PPFxYZOnBUedzloQHGWNRP2Y
         tKIOH7tY2T+mzWU+sVVWV3SZ2jsL2Xlr+E4lrHDY6hojns+lycMVWVbGFdtxSGI5gbu1
         D4uCh6e0fCLDimeDMBrzehe1jB+AabJ8njVdBvKgD4Mhq5kxzXINdaooCC1dNPtK4PMt
         1HsOOi59W7U2DyYB/JDWpc7XD5ltE6AdaI3YxfprBH5j6tnfJt8leMAN/w3ELLhQlZFf
         5FG81Bltx6ylZwc9Jzvlwg+OPjvkh5WWPoJhTMgBRBlhNfZW64QNM8LnENHjsp3UYasI
         SRUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797119234; x=1797724034;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VCVFPYWf0CxRyJuzGiflJ0Vn/DxnppUDw0U48d2Y4eo=;
        b=oBWDaDD4hHBst18lpniV4eXuBf0DyXXjpqIWTBhA+879FLZbcgCkgWHP5/gqHw0TW2
         RPL63vSsSpW0spg8RskoSpgc+IqXqDkCi3CsXQlZs4j4W9Jjbq73O4OBmX5ka/HAKu/K
         i+XDyv8nDW472tipiGJUS3CNFjouoIfwsdHc88F9MvISj2vtuctTlBStIc1QHARoMujj
         w+PifRq6g/mV0Who9x/CfNG02d9P+F6gxPoY7t92Yg9dwBGWK3MH4Rp4/2fnsJUEAkDc
         JkkS9JwaHhixG9FZdNGtA+G8KkOVbK5pQEQGrP1aP3yP8XKfijbCfM2juNlTXE3p9B25
         vWnA==
X-Forwarded-Encrypted: i=1; AL+hErF2ozOJ1+a75bL48aM4YToaF+VxPCkh3z+CDrxI8l+PdXwVi1IqePFCEeJdvijeozvlMrTsTSWIt3PHIszf@lists.infradead.org
X-Gm-Message-State: AB4q+uE5FnWEo517aEk/+3TbN5QkJE/D7TMYdib5fFV/aWN11KPNXu4N
	4je0Dty47HLL8Smg7l8qiAJbeseN/11/xEQIdAzNTB2xhwcED1JCYDM4u+1wo3WwC7uCjYqQN4Q
	w5f0cT9wKPIK4VVlnNQgQN59DVLbGHtE=
X-Gm-Gg: AZFdTZe7HL6+JHOmMc6IJgc2K+kpfEKxXDOoNx2YmLL/hs4FX94cwcrZvNGnFTWef4y
	ug9wKu7nXWWrUZRcvWgmLFl4dziHWF83PiMEzlAjvhWbRMHmwGxZdTjUKNsQGsk5UXb7vn2UwTI
	6t8OtP7H5DT8ZfbdiU5eIjX5dW43biKF5DOxW2RAXn5TsMa8tMedUMha3sZ/9oELjOWXlDElR3y
	bDU+6475pxaRkXOSxTItdC+a8ptGNbzH8Bo921whKc3nZzT3jffOQJkfS1kYufbiP8hYIhBa1Uz
	6teIfDlDRqLJsiQA507MUa2ovPzBS06BCmVxxukOar43MrcnpW46Djj6kOTdl1Q0fZVP1FClTUI
	W/yffIEwxU/EyotSfFq/TBN/FG9dfwGfdq1/eCSRStK6vkOxVLXIPM+KB6pHIat9ZoeKgHw==
X-Received: by 2002:a05:690c:6893:b0:8b7:6073:2114 with SMTP id
 00721157ae682-8b7775757acmr6327797b3.28.1797119234508; Sat, 12 Dec 2026
 15:47:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr> <20261212-aml_pll_clock-v2-11-e23b60e8a3d8@aliel.fr>
In-Reply-To: <20261212-aml_pll_clock-v2-11-e23b60e8a3d8@aliel.fr>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 13 Dec 2026 00:47:03 +0100
X-Gm-Features: Aa3M54r1LOfe753yBKdWQiUmQQdxNv9da-5e1E7E56udmu9KyNji_Usywq7hn-c
Message-ID: <CAFBinCCFR5PFMz2jGqFQ9y_Ca_i2twbDfHaq1sPbGyysPjQ8aw@mail.gmail.com>
Subject: Re: [PATCH RFC/RFT v2 11/18] dt-bindings: display: amlogic,meson-vpu:
 add clocks and clock-names
To: linux-kernel-dev@aliel.fr
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jerome Brunet <jbrunet@baylibre.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Kevin Hilman <khilman@baylibre.com>, Jian Hu <jian.hu@amlogic.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_154716_002032_AB31A346 
X-CRM114-Status: GOOD (  16.52  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgUm9uYWxkLAoKSSdtIGhhcHB5IHRvIHNlZSB0aGlzIQoKT24gU2F0LCBEZWMgMTIsIDIwMjYg
YXQgOTo0NeKAr1BNIFJvbmFsZCBDbGF2ZWF1IHZpYSBCNCBSZWxheQo8ZGV2bnVsbCtsaW51eC1r
ZXJuZWwtZGV2LmFsaWVsLmZyQGtlcm5lbC5vcmc+IHdyb3RlOgo+Cj4gRnJvbTogUm9uYWxkIENs
YXZlYXUgPGxpbnV4LWtlcm5lbC1kZXZAYWxpZWwuZnI+Cj4KPiBUaGUgVlBVIGRyaXZlciBjdXJy
ZW50bHkgcHJvZ3JhbXMgdGhlIHZpZGVvIGNsb2NrIHRyZWUgKEhETUkgUExMLAo+IHZpZF9wbGws
IFZDTEsvVkNMSzIgZGl2aWRlcnMsIEVOQ0kvRU5DUC9WREFDL0hETUktVFggbXV4ZXMgYW5kIGdh
dGVzKQo+IHRocm91Z2ggcmF3IEhISSByZWdpc3RlciBhY2Nlc3Nlcy4gQ29udmVydGluZyBpdCB0
byB0aGUgY29tbW9uIGNsb2NrCj4gZnJhbWV3b3JrIHJlcXVpcmVzIHRoZSBWUFUgbm9kZSB0byBy
ZWZlcmVuY2UgdGhlIGNsb2NrcyBpdCBjb25maWd1cmVzLgo+Cj4gQWRkIHRoZSAiY2xvY2tzIiBh
bmQgImNsb2NrLW5hbWVzIiBwcm9wZXJ0aWVzIGRlc2NyaWJpbmcgdGhlIDI1IGNsb2Nrcwo+IHRo
ZSBkcml2ZXIgc2VsZWN0cywgcmVwYXJlbnRzIGFuZCBnYXRlcyBkZXBlbmRpbmcgb24gdGhlIG91
dHB1dCAoQ1ZCUwo+IG9yIEhETUkpIGFuZCB0aGUgdmlkZW8gbW9kZSwgYW5kIG1ha2UgdGhlbSBy
ZXF1aXJlZCBzaW5jZSB0aGUgaGFyZHdhcmUKPiBhbHdheXMgaGFzIHRoZW0uCj4KPiBUaGUgZHJp
dmVyIGtlZXBzIGxvb2tpbmcgdGhlIGNsb2NrcyB1cCBkaXJlY3RseSBpbiB0aGUgY2xvY2sgY29u
dHJvbGxlcgo+IG5vZGUgd2hlbiB0aGUgcHJvcGVydGllcyBhcmUgYWJzZW50LCBzbyBvbGRlciBE
VHMga2VlcCB3b3JraW5nLgo+Cj4gU2lnbmVkLW9mZi1ieTogUm9uYWxkIENsYXZlYXUgPGxpbnV4
LWtlcm5lbC1kZXZAYWxpZWwuZnI+Cj4gLS0tCj4gIC4uLi9iaW5kaW5ncy9kaXNwbGF5L2FtbG9n
aWMsbWVzb24tdnB1LnlhbWwgICAgICAgIHwgNDkgKysrKysrKysrKysrKysrKysrKysrKwo+ICAx
IGZpbGUgY2hhbmdlZCwgNDkgaW5zZXJ0aW9ucygrKQo+Cj4gZGlmZiAtLWdpdCBhL0RvY3VtZW50
YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9kaXNwbGF5L2FtbG9naWMsbWVzb24tdnB1LnlhbWwg
Yi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvZGlzcGxheS9hbWxvZ2ljLG1lc29u
LXZwdS55YW1sCj4gaW5kZXggM2FlNDVkYjg1ZWE3Li45OGY5NTViMmE5ZGMgMTAwNjQ0Cj4gLS0t
IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2Rpc3BsYXkvYW1sb2dpYyxtZXNv
bi12cHUueWFtbAo+ICsrKyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9kaXNw
bGF5L2FtbG9naWMsbWVzb24tdnB1LnlhbWwKPiBAQCAtNzQsNiArNzQsMzcgQEAgcHJvcGVydGll
czoKPiAgICAgICAgLSBjb25zdDogdnB1Cj4gICAgICAgIC0gY29uc3Q6IGhoaQo+Cj4gKyAgY2xv
Y2tzOgo+ICsgICAgbWF4SXRlbXM6IDI1Cj4gKwo+ICsgIGNsb2NrLW5hbWVzOgo+ICsgICAgaXRl
bXM6Cj4gKyAgICAgIC0gY29uc3Q6IHZjbGtfc2VsCj4gKyAgICAgIC0gY29uc3Q6IHZjbGtfZGl2
Cj4gKyAgICAgIC0gY29uc3Q6IHZjbGtfZGl2MQo+ICsgICAgICAtIGNvbnN0OiB2Y2xrX2RpdjIK
PiArICAgICAgLSBjb25zdDogdmNsa19kaXY0Cj4gKyAgICAgIC0gY29uc3Q6IHZjbGtfZGl2Ngo+
ICsgICAgICAtIGNvbnN0OiB2Y2xrX2RpdjEyCj4gKyAgICAgIC0gY29uc3Q6IHZjbGsyX3NlbAo+
ICsgICAgICAtIGNvbnN0OiB2Y2xrMl9kaXYKPiArICAgICAgLSBjb25zdDogdmNsazJfZGl2MQo+
ICsgICAgICAtIGNvbnN0OiBjdHNfZW5jaV9zZWwKPiArICAgICAgLSBjb25zdDogY3RzX2VuY3Bf
c2VsCj4gKyAgICAgIC0gY29uc3Q6IGN0c192ZGFjX3NlbAo+ICsgICAgICAtIGNvbnN0OiBoZG1p
X3R4X3NlbAo+ICsgICAgICAtIGNvbnN0OiBjdHNfZW5jaQo+ICsgICAgICAtIGNvbnN0OiBjdHNf
ZW5jcAo+ICsgICAgICAtIGNvbnN0OiBjdHNfdmRhYwo+ICsgICAgICAtIGNvbnN0OiBoZG1pX3R4
Cj4gKyAgICAgIC0gY29uc3Q6IGhkbWlfcGxsX2Rjbwo+ICsgICAgICAtIGNvbnN0OiBoZG1pX3Bs
bF9vZAo+ICsgICAgICAtIGNvbnN0OiBoZG1pX3BsbF9vZDIKPiArICAgICAgLSBjb25zdDogaGRt
aV9wbGwKPiArICAgICAgLSBjb25zdDogdmlkX3BsbAo+ICsgICAgICAtIGNvbnN0OiB2aWRfcGxs
X3NlbAo+ICsgICAgICAtIGNvbnN0OiB2aWRfcGxsX2RpdgpDYW4geW91IHBsZWFzZSBpbmNsdWRl
IENMS0lEX1ZQVV9JTlRSIGluIHRoZSBuZXh0IHJldmlzaW9uPwpUaGlzIGlzIEhISV9HQ0xLX01Q
RUcyIGJpdCAyNSB3aGljaCBpcyBzdGlsbCBwb2tlZCBieQpkcml2ZXJzL2dwdS9kcm0vbWVzb24v
bWVzb25fdmVuYy5jCkl0IHNlZW1zIHRvIGdhdGUgdGhlIHZzeW5jIGNsb2NrLiBJSVJDIHdpdGgg
dGhhdCBjbG9jayBkaXNhYmxlZCB0aGUKdnN5bmMgSVJRIG5ldmVyIGFycml2ZXMuCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1h
aWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
