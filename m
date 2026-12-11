Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C583606A68D
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 15:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F32yyKaf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g2dReoj1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z3sOJSYG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VyT5OD5g4TqbBNZPuHmceDNOlB0j3XSAY4YeRPv7BjI=; b=F32yyKafdo2qfClUojVOY+JO3S
	vrSPiBQcaPIj5Gylh7b8vmC5IMislV3Ht9HYM8wZTHQB+K8yu7XTumzwM3zV1dcwkrYjzmS6r7Ppr
	4g9TfYWzlVMLkP8kaIy4kIpWxS+QfLFMjHUnh3KiFoIkulUJtaqAVUxY/3k9UscfWIxrE298CyjCm
	1bVtRzsBuwRNVBZnNBRPv38n9NAdmnKGiJglpheOAYk9g5MSkvZnu3yp+rccm5EgTg3qgznS+MaSo
	d8JGQPxuvK+NxXUK/uC7oxoIQLWulplFNqSx17ULdvQ9Wh8QJQLW1ZYLk4fH4ITJCITXkfxapooy2
	cHvTm4kw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2bU-00000001AX6-2YkI;
	Fri, 11 Dec 2026 15:32:12 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2bQ-00000001AVd-21Ke
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 15:32:11 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEw1Z13933131
	for <linux-amlogic@lists.infradead.org>; Fri, 11 Dec 2026 15:32:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=; b=g2dReoj1zxCfTtx+
	0Fx9LxaQTFo039+xHEBnbhCyNbbj2ALhsiE8yVSMH4Fj4LHLCKf5RbJ7YCo7Ji4k
	gfp39ZBe3srgkj23P9ryKb409xoF6g2h7lIDsFCFu9rjrZo7sjJyPn0aAwt/FDCN
	QKAN1ZN08//vPdWgxI6SNb3j6piZ0GGtHRN4hpynQ0VcKf/XqJKo9afXwV0nsFjQ
	0jPIF74vXvIUgZXFWhJJi7dEVCbOyLPzAHTAe6nNYfUc0vJirSuo0Hu2Af94r7FB
	ov4Tovx09+qN3KvDaJW5FC/bm7DSqbaPKCCzM54rnWJnmCaGVZLctKcQQ/q5u1Xw
	fsql+Q==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgkd7r47j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-amlogic@lists.infradead.org>; Fri, 11 Dec 2026 15:32:07 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f14314e32eso8984475ad.1
        for <linux-amlogic@lists.infradead.org>; Fri, 11 Dec 2026 07:32:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003126; cv=none;
        d=google.com; s=arc-20260327;
        b=evAiDGETdatPGOCG3BF+nvZNuvfedBGNfFt/iwDU7o0cUrCoiOwej4kRk46HVCtsZa
         kkwd/fvUQdcyh24i/tnWae68HtnnIQY5IOhfV8RyJS9HKonGKdyzhXl36kPZ2QN+Y8X7
         ye43+6c8k7UV9ZYnHr3hFTUimWncruZqLw9GLUZaut+/vkrg7EZJBFQLGE/XR3D1q9XN
         DlZsUwX7yIU0GRLqievtPQuEJtDhZmCaTYA2vzoh/ehh276+YETW9awgPU7kDCP7Rp0o
         lCzuBZJjGbk8qF6ZciHJ9OabYOFZDELVrSOnwtBm7TCPdpkZkE5e0+7XGb14beNq3QYS
         fTgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=;
        fh=9V1LqMbVY7I7oqmXobWZaqSFNry8eWe19FxROK4rGIg=;
        b=fLJ1QhgttYEnO3P11G6nWEeZvdiAfec8gvMLNvxnO5WzCoBPw5TDxCaYb6q7fXcC8Y
         ibqMZ6tWbhTXwmOTOJisACLP39TY2BgNALDSdvme39JF8YwAPWQq5OYtyvRLNBIPcGXw
         K0GPfd8PW8yxZ6RpfXcjwiqtwGqp4HwUdIZUtwExikKVVesqGkFW1KkFkR4BjivyrICo
         8NjOoIGOmrzGac2Y26Qi2sotjMGOXpxQ4KT555gwrxWeJjXRTRKA9uEbfbPToDwmf1qa
         1rA7qJzqFQTo/s4UAshPLsYNPgfQkw73ac+4WCf5HFN1I+9ypvJNaLkhTZSOgR74wzJx
         l/vA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797003126; x=1797607926; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=;
        b=Z3sOJSYGQo+l9E71LpiIedlKOPOR7q8dKT+qIo7CbOiuK6940zsLhsEc8WYJOx4kng
         laZ/NnblL08wLDC1vFHnZGdfY01cGoTDf/ayyfl87RSxhYG4U8QTEm3mjI6bok4YVzp/
         Q6JzbPxeBNFg6AAQMdNBfjAgqLHZZtUDsWdNKtxr0v4zq8sqRvwjNHWvH4M4kxzdcrFN
         sXq/v5x9bv13sFmHxTI6eE0/cKPAyn+usnYFyXoD++0SpsqLke8htfcL0ySmyTldZ7XK
         hMTaBlmEFi0RTWnvrfOrVEiSuZHeetJg4IkBHntUAfISe05X2aGqzlhE0QFWj+Y1sbeT
         tXYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003126; x=1797607926;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=;
        b=a6Q05iBhw/C6zcXUc57gGV63qtPysaYELR59qsVcMtE2tfwDWgE5Lt4IBCdCVUOhrW
         IDTPAnhCclLInWGPuGibCwaG5qS+SgJr6zHanybFu+Yok/yP9tpKu2jyBu/mxMAuowRg
         BLtnLznxes8Pq6TjMDMhKKBaqJSSs7GB7HorK9qspMhofYjgVlfzxBZC5SsqBVLrlmP+
         tU2BBVu1r4SyrDhIkinhS2wz7W/Orm7DDRW6dVZND1GzZBSNe8sHeD5YHgD4efLLUbZN
         2ZudqKZSdE/SJ6P/E+pSCK3OvlYg11X2J0UBeyPnJoOIpWgp8qpJsvnClb8yBXIjZdCK
         qX2w==
X-Forwarded-Encrypted: i=1; AL+hErHsUKRDNFghwivl4wae+YYKD4BDnmh6dzwFf0VVsNV//Xm5Un0NDZdVkykGUuuItRWWPEWGwcIGOcNG/kxy@lists.infradead.org
X-Gm-Message-State: AB4q+uEn1LqgU8cEu2rSAmT8Zj9wp6lJNIy7+aMHR48/uRPRUfNaaEB+
	IAbG2fUxs2lEojxqwHrC/z0+T5knytRMd+gLUXDzIejdyefntPI64ZfHDFRivRXtzCLtj67Be7+
	Arg55nuqNJJT1g9/8XW/vjkvmxlBwjJ8sN59RLQhfu4EI7yuyu+m6wmn9ilNyy+MVJKbwzFP1N2
	bJT1kV23d3Ob/bBJQMnhCcqyieyTcaJD0mxT4gq+AkFm/95Vkc
X-Gm-Gg: AZFdTZcTzbOYKZzCsMnYO9Ynf5d0pRpsAa5fkTxsxkZnVqOMTgTs+dBFQlpavqjaYqJ
	Gbd47laxwYGlKhtAbHCkSKKNfXaLr2C67B4fa8R2h7C0kZ12pWPbeZ/8jfnEFymZ3iM8bUc2nZw
	1ClNWNoA1SsiT11Kd7fBUoz+erMsJ3sseieGWnRd1rj+F4ADvKM1LCy9g/82K2Eo9zhKo3
X-Received: by 2002:a17:902:cf4a:b0:2e9:4175:3065 with SMTP id d9443c01a7336-2f47b59a41amr34560395ad.4.1797003126377;
        Fri, 11 Dec 2026 07:32:06 -0800 (PST)
X-Received: by 2002:a17:902:cf4a:b0:2e9:4175:3065 with SMTP id
 d9443c01a7336-2f47b59a41amr34559995ad.4.1797003125842; Fri, 11 Dec 2026
 07:32:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-7-5ccdf57a6cf5@aliel.fr>
 <CAPx+jO_xhY+xmQ+6Mcj2OhKN3P9J-wWv=qJVB6gXk6GJ_n-KnQ@mail.gmail.com> <66df53ae-469f-412c-bec8-29652ec65eca@linaro.org>
In-Reply-To: <66df53ae-469f-412c-bec8-29652ec65eca@linaro.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:31:54 +0100
X-Gm-Features: Aa3M54o0AHyDZKzV7xTB8re2JQy-tjE6ZCuWHLIgFxcrYzvUgzyQ99gUq9qfpQc
Message-ID: <CAPx+jO8U6-AcVDoHaWKQyXT0vNekLXWPNH3KHrkVJTxZfCRyvg@mail.gmail.com>
Subject: Re: [PATCH v6 07/13] pmdomain: amlogic: meson-ee-pwrc: power up
 memories for boot-enabled domains
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-kernel-dev@aliel.fr, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
        linux-pm@vger.kernel.org
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX5/KZNiUv1IQO
 foG6k4XDHVOnbSE1zQTTprsKgJ0qFSAXJtkEbC+naigWapVx7SpnRkNvN9oB6xR/m2J8ShWF9fm
 tTJTeWHvw1kdne5PC8WdSyUWNBHtdOU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX/rhZpErBTRzZ
 oCLIbAjacHep/TDBHrHOrNDHcfhu+vUTTx5edmmwzC8m5t2xjx4Yz/IJgWhgR7XEiv/oxr3DuXz
 KEw0S5KKiw7HgF46BL/opIHWzlT/HAkcb5N3klzPEmZ41RTurQ32RtUz8DlWbPga3FiFAB0pr1S
 58sA+7P6toGkJBl4YrP1oPyk4tbUZgga+Lj6RHe3lfznw+bA7iRgVWf3mtyMV3Oa1k6luZN5EZG
 ZTNk21aDtFSaDD/NG3/EVYLsBfNZxiTd8+mVOQSmcs8zT94pxN1jsJij4yj6oTCXwiXW+8qrfDa
 9Va20upAobsJK8YRSjMKtPmnT1CjErwJZ2NIugziK11U2k1fCIjJkYWPjHhqZ5Y1RLrgNI+yMuv
 vA/5do4KsQcO3BY3iWiIjXxYUxzHkAcKhJsx/SWv+PGE/TlYIB4LYV44k4lkqJdAD6KSwWmkXxr
 t8Cr3q9v/gulzekpQiw==
X-Proofpoint-GUID: EuTjqBU0yAa2Ij_KpCiRKanf0RbHA9in
X-Proofpoint-ORIG-GUID: EuTjqBU0yAa2Ij_KpCiRKanf0RbHA9in
X-Authority-Analysis: v=2.4 cv=MJf1C8Zl c=1 sm=1 tr=0 ts=6b1c1777 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=KKAkSRfTAAAA:8 a=VwQbUJbxAAAA:8
 a=ez_H8jcoNtZoNmzgZRYA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 suspectscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_073210_387581_432414C4 
X-CRM114-Status: GOOD (  20.10  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgMTEsIDIwMjYgYXQgNDowNeKAr1BNIE5laWwgQXJtc3Ryb25nCjxuZWlsLmFy
bXN0cm9uZ0BsaW5hcm8ub3JnPiB3cm90ZToKPgo+IE9uIDEyLzExLzI2IDE1OjM2LCBVbGYgSGFu
c3NvbiB3cm90ZToKPiA+IE9uIFR1ZSwgRGVjIDEsIDIwMjYgYXQgOToxNOKAr1BNIFJvbmFsZCBD
bGF2ZWF1IHZpYSBCNCBSZWxheQo+ID4gPGRldm51bGwrbGludXgta2VybmVsLWRldi5hbGllbC5m
ckBrZXJuZWwub3JnPiB3cm90ZToKPiA+Pgo+ID4+IEZyb206IFJvbmFsZCBDbGF2ZWF1IDxsaW51
eC1rZXJuZWwtZGV2QGFsaWVsLmZyPgo+ID4+Cj4gPj4gV2hlbiBhIHBvd2VyIGRvbWFpbiBpcyBm
b3VuZCBhbHJlYWR5IHBvd2VyZWQgb24gYXQgcHJvYmUgdGltZSAodHlwaWNhbGx5Cj4gPj4gdGhl
IFZQVSBkb21haW4gbGVmdCBlbmFibGVkIGJ5IHRoZSBib290bG9hZGVyKSwgdGhlIGRyaXZlciBy
ZWdpc3RlcnMgdGhlCj4gPj4gZ2VucGQgaW4gdGhlIE9OIHN0YXRlIHdpdGggR0VOUERfRkxBR19B
TFdBWVNfT04gYW5kIG5ldmVyIGNhbGxzCj4gPj4gbWVzb25fZWVfcHdyY19vbigpLiBBcyBhIHJl
c3VsdCwgdGhlIG1lbW9yeSBwb3dlci1kb3duIGJpdHMgb2YgdGhlIGRvbWFpbgo+ID4+IGFyZSBu
b3QgdG91Y2hlZC4KPiA+Pgo+ID4+IHB3cmNfZWVfaXNfcG93ZXJlZF9vZmYoKSBvbmx5IGNoZWNr
cyB0aGUgdG9wLWxldmVsIHNsZWVwIGJpdCwgc28gYQo+ID4+IGJvb3Rsb2FkZXIgdGhhdCBlbmFi
bGVkIHRoZSBWUFUgd2l0aG91dCB3YWtpbmcgZXZlcnkgbWVtb3J5IGJsb2NrCj4gPj4gbGVhdmVz
IHRob3NlIG1lbW9yaWVzIHBvd2VyZWQgZG93biwgYW5kIG5vdGhpbmcgaW4gdGhlIGdlbnBkIGZy
YW1ld29yawo+ID4+IHdpbGwgd2FrZSB0aGVtIHNpbmNlIHBtX3J1bnRpbWVfcmVzdW1lX2FuZF9n
ZXQoKSBpcyBhIG5vLW9wIGZvciBhbgo+ID4+IGFsd2F5cy1vbiBkb21haW4uCj4gPj4KPiA+PiBU
aGlzIGlzIGEgcHJlcGFyYXRvcnkgY2hhbmdlOiBhIGZvbGxvd2luZyBwYXRjaCBkcm9wcyB0aGUg
ZXhwbGljaXQKPiA+PiBISElfTUVNX1BEX1JFRzAgd3JpdGUgZnJvbSB0aGUgbWVzb25fZHdfaGRt
aSBkcml2ZXIsIHdoaWNoIHJlbGllcyBvbiB0aGUKPiA+PiBwb3dlciBkb21haW4gdG8gcG93ZXIg
dGhlIEhETUlUWCBtZW1vcnkuCj4gPj4KPiA+PiBTaWduZWQtb2ZmLWJ5OiBSb25hbGQgQ2xhdmVh
dSA8bGludXgta2VybmVsLWRldkBhbGllbC5mcj4KPiA+Cj4gPiBUaGlzIGxvb2tzIGxpa2UgYSBz
dGFuZGFsb25lIGltcHJvdmVtZW50IGZvciB0aGUgcG1kb21haW4gZHJpdmVyIHRoYXQKPiA+IEkg
Y291bGQgcGljayB1cCBmb3IgdjcuNT8gUGxlYXNlIGxldCBtZSBrbm93IGlmIHlvdSB3YW50IG1l
IHRvIHF1ZXVlCj4gPiB0aGlzLgo+Cj4gWWVzIHBsZWFzZSBxdWV1ZSBpdCwgYW5kIGFkZCBteToK
PiBSZXZpZXdlZC1ieTogTmVpbCBBcm1zdHJvbmcgPG5laWwuYXJtc3Ryb25nQGxpbmFyby5vcmc+
CgpUaGFua3MsIGRvbmUhCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmlu
ZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1hbWxvZ2ljCg==
