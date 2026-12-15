Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E59E2606A31F
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 14:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hNQr7TQ2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yiep0GmR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WqNbjpZB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ps4ouJV5N7EDn7IUU7PVebw0Q5v2IBIenl2GZqc2TcE=; b=hNQr7TQ2k2he5rV8jr6RN2hRhJ
	7uOz8RHkpppWT2Ac/6YimsF+IHZEJwSHrrarfgD0D+GFZKl2l+8/gModItFz2AAtA52l84hbudzhB
	gnu9PgcNmwq/uwpUK88KYxLzi6mJLjw/iXPw63PtPK4DsjBB0DmbwodVcK5uBphYJnmGv6/gK5zEQ
	H8nMQkvKFU2yginMS+4fSYeINvJe3bljSbNKsO0cbArozTHT9b3zPvYeYValikCYy0MBWqgVHsv/W
	nhATEpRixdy75qP5AOYQeLGeelsZFUmpo6hot0nBT90rDVEm920u5CFLIsE97zisshORX+t2JnN+J
	D+cDIPcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdT5j-0000000AlUG-1H6a;
	Tue, 15 Dec 2026 14:01:19 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdT5h-0000000AlSr-1SSM
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 14:01:18 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1DCv2602871
	for <linux-amlogic@lists.infradead.org>; Tue, 15 Dec 2026 14:01:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=647j28u+zUpDcGGyLnlNmsIg
	pwbEi8u/MItU691N/4w=; b=Yiep0GmRnxHfVkQyzb2LGprkc8Llag1bF1DQkl6x
	z5f7syniEch7Iyrrk6rA6KW0ixwNy+ZQ9dIZ9mjvV46yPoGBInrzxVNATtlmmsTS
	05SIob0MBa9r+IZMpU3/DjbT9Llg8m7Q1ja7UMLG0BA3o7PTxTpl5xEL0yrf2/a6
	NTTbSgLseBDGFJonUoL0PosAs01fEPcCdQEZnriFZT9IQklFt6Kpc+AkrfN7VyDk
	xqN2FY/WTl+Kkw2tyb9oWndbnvVW6CLA92uLS2ZT2ihXKbqkrT3C/GqChjvCQsG6
	sR7dZpqTMyno1ojq/UXC98g27T9C1djBeqMBlzNjXAcZwA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma1vs2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-amlogic@lists.infradead.org>; Tue, 15 Dec 2026 14:01:10 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f03a63cf46so182274e0c.3
        for <linux-amlogic@lists.infradead.org>; Tue, 15 Dec 2026 06:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343270; x=1797948070; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=647j28u+zUpDcGGyLnlNmsIgpwbEi8u/MItU691N/4w=;
        b=WqNbjpZBURCgzmKbCBMSliWC4dE0vDX5O865IfZdiQBlOBkMoCpQ2jhAZfaVHWY0jU
         WmJKXXSbp6XwkYCUp7HuIwuYaKJZUBe/7lHPPbRpyVrHavZMIQjUx9DB+ZXPXDpS/uFt
         cD1ue12MLoG9fu7q5BUDaTrLpsW0pK43u6kW0sbYjAp+X43+w7zhvwuOE1jwHvzlBtgu
         O8ry2JD/8S6GlRUfNlNstj/WkDnTFJsrSHxZJEPX8mpVhAZxUV8liFNTASf7tPkz1v1K
         tN5hM/CobVsd7ROF2MfSb4PetQTFQJWCGK3ePb+QPLcZq963wRC3uT4L1JC2eOJkVWtw
         tQrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343270; x=1797948070;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=647j28u+zUpDcGGyLnlNmsIgpwbEi8u/MItU691N/4w=;
        b=bxhOpVcOwSoFOExs3rqVD/dLEttATC3NRxYJMvkMpbzUE8wvIVJUIjn48jP2spniz7
         ESYdszJ4DDU3klHV3gTsM7Vg3/KNggmhuQMF6SrBdPuUdyhZmC8A40v9/ly8BfX6HbCh
         XSr0iJPYZhX8bHcNfLLmRcw4GriVtnR2tLBGTZ7wIChKuNZ1ukxt75iTmuIzpKRBNz0g
         QrfZkE91tVKfTWab4jeHF9GVegbQgEOFcOiDXIg4oFZPtcoaXlRMsb/6KG7IP8+3Q0EJ
         O+h4SoyHieuAim1dgNh7fwrdtdC3b9wt6zeqfC4C72U0qPg8nos0/lxzY6fduXkc6RVg
         MT3Q==
X-Forwarded-Encrypted: i=1; AL+hErEnerHw+yyN3qfP7P8Ar/BEo6PbEctI8+si5NFqouPr/nI5nJ4QwnhfryJUMZ0jyrYySSMsEpmDk2Np/nqt@lists.infradead.org
X-Gm-Message-State: AB4q+uFI6njbm+0jmkIiovErRfcNRrscDW5tL4eBvl/6Ag4PlKJVdA4W
	0WtUwvRWjgvIE5mdhIezc9fkn+Ymfrpoyf/fc4Mo83JYGPIq4NJijCxWS9z+8u0d2IVVfjLFxXS
	j5sfDUAvRzFKtrBazUymbvJSlcUssHauBe0069nr9mGjXeTOaxB+XZGg/T5hJ/RLC1iM5e1tRoA
	==
X-Gm-Gg: AZFdTZcViY1T5jtn07pzvqjl2xqPVhWG/enjGXBm4O8NiR8qFUuZiILjK7AGNr0BJGV
	lNlwNwfEuJmJgetcu5npOus6UpFkAUbs+xiJOZCvkIe937mgxVNIoztl/k+aEVonTFWgScTdG+M
	3i0yIx2ZU6i9pEV70I0qFmx6+yh3Lk+FZtDxNook+Dk61WaTe/fQ5zwb6tq3gsF7NFhW39Rkn+P
	zBwZKC1zt5oaiZbM0S1NxUiH40vkpp3Rd6xMurYfLAFr3S+9y9GbIkOPsDBXIwEnR96CjLtnRGu
	/0gdkz76P7Hn2fA2rSBUNq5VIPJFi0Pa2gflIFSPLv1bBLlZkIYH8kP6XITywNzCl7N5jW/EBtM
	q9MW3se8mCzeXv42QODC9NOxPQQdTiMDJ/12s32pAc8X/ks3n/EfXphCbCtENZHgCdg+FmQ==
X-Received: by 2002:a05:6122:513:b0:5f0:4f22:b3e7 with SMTP id 71dfb90a1353d-5f180224094mr4244314e0c.10.1797343269580;
        Tue, 15 Dec 2026 06:01:09 -0800 (PST)
X-Received: by 2002:a05:6122:513:b0:5f0:4f22:b3e7 with SMTP id 71dfb90a1353d-5f180224094mr4244231e0c.10.1797343268919;
        Tue, 15 Dec 2026 06:01:08 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9f09adc8esm1009594f8f.21.2026.12.15.06.01.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:01:08 -0800 (PST)
Date: Tue, 15 Dec 2026 15:01:06 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: Guillaume La Roque <glaroque@baylibre.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>, linux-pm@vger.kernel.org,
        linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        Liming Xue <liming.xue@amlogic.com>
Subject: Re: [PATCH v5 1/2] dt-bindings: thermal: amlogic: Add C3 CPU thermal
 compatible
Message-ID: <ayFIIjUc-nseSFXz@mai.linaro.org>
References: <20261215-c3-thermal-v5-0-6f240546e666@amlogic.com>
 <20261215-c3-thermal-v5-1-6f240546e666@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261215-c3-thermal-v5-1-6f240546e666@amlogic.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXyDvRq2GzwxQL
 +AqC/WwjLw3+RP0vUCMQjr9C1ZE38hP6obJcJ5L71iXlj5JTpkQ+d76P16AjooAUPC9VfOTItzg
 FkWBnmDRkgteadJZHUDjb2mYRXb6FE4=
X-Proofpoint-GUID: NY5TlPAwxPaASjL64tQ_prT-JAOyLs5h
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b214826 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=BY5PBP3jAAAA:8
 a=av3bsWqm2hqw359KhfEA:9 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
 a=XD7yVLdPMpWraOa8Un9W:22 a=gQW0MTutLl7eKD3OLfcZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX2geUbp4kokQk
 Tm8uMu8VCCALJCQDltEn/DUUIY5h+hqg1lvq5Ib0PoOvwwAam7CQbhkZuqNwLDfJFupB86KrxlO
 8PCYWRmmc5lNqCvO5Z9lGj+g94cvtZdhg3fWIsqbw6H2meHPcX+E+osAOTA4oLIVsrGJsTcxA7f
 kdtxaGSMnQ7T2ABTdYAH+W0tsQJkuODxLp1NwyqayAF5CCVTSIF7mShwlVN2AsTmXRWLunz5BDI
 tHmHtJHAEtxFrWxDeuDjljhnpSPus4chBzxl3HHfQoJZzAsJ3vPdTZNbpeeibbv9KglW6CR6po2
 8aFePeCmuZCMWstozjIG+JhS4rmkWeF3fMAAGaJCs9grTGVE6BxzA8TGI/g/+ZUdvP1hZd69CwM
 JzvmdUrRLnzpNnMn166pL0iJvdt9LhJJGmpSBoo4PUW/PASajYKfkDR/tEdhVMvGPRQGzBkowdd
 fR69W2A7rSft0151m5A==
X-Proofpoint-ORIG-GUID: NY5TlPAwxPaASjL64tQ_prT-JAOyLs5h
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_060117_512683_F4A96619 
X-CRM114-Status: GOOD (  11.98  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 02:33:23AM +0000, Xianwei Zhao wrote:
> Add amlogic,c3-cpu-thermal as a variant of amlogic,t7-thermal in the
> thermal binding.
> 
> C3 follows the same thermal data access method as T7, allowing it to reuse
> the existing driver implementation without additional driver changes.
> 
> Co-developed-by: Liming Xue <liming.xue@amlogic.com>
> Signed-off-by: Liming Xue <liming.xue@amlogic.com>
> Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
> ---

Applied, thanks

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
