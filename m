Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332AF606A31A
	for <linux-amlogic@archiver.kernel.org>; Thu, 10 Dec 2026 18:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2DwF44de;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jixWteGM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iDJ7yD41
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nq8Cj1oxwlmXR2IIMPkcRBWvirkG87gne2K8XzolWgI=; b=2DwF44deDH80Vo0kE1pOlJknqF
	EKuHCvzKIyQ+pcisEogQvEQvj+A8BlmwNjxoIyWsdGEzoZ7xz0mYowylGt5rjl/3ylwL4+Ln7g9j2
	vVI5BPR2CsCP0d+mvkHNbpWi22XpxpH4/cMrdgK5BbPI5BeeRff6pceeonoq9RFdqj2TuYxsPAra7
	0+vUm20r1xxFneNPUM8FLRZDqPDitKWAfdsOljkhax8YndAaHiZIfoaGsB47NeP0ZH6jEVnCCUt7L
	8HsGTYjxqQMdMy67wuSjkBy7YlIGhG9MLRErTeKHwFzqgHuX7ndL13pusJ7A9D3Rmfwd4XllNym19
	Gwkzar+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiRl-0000000GDBH-3HBn;
	Thu, 10 Dec 2026 18:00:49 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiRT-0000000GCzL-3qQx
	for linux-amlogic@lists.infradead.org;
	Thu, 10 Dec 2026 18:00:38 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADrwa21715455
	for <linux-amlogic@lists.infradead.org>; Thu, 10 Dec 2026 18:00:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XW8NU7XB+kYWPvyawO9o4nymFwCRlXG3Im4ip6HS58g=; b=jixWteGMkZx9gSZe
	jxqbmHoKiFue7EHnxx0Mtb41c+HCDY2DCYgfWcCcEaJFr+2lPZk8tL+oyHFxvvHl
	kn6/ErOIr3qzyJsJSVQVw20CF5oSohdskdQl6vjfh7XvAO4ToCUrIwsOo+YjZF/p
	NjYxHEVK0MPMH3oHg38USc71ffvggvu0mbd+7s2SW96ASiSG2Dlmh+IfIZDq3UI/
	7nkrjfBjgN3VQ1ijrkPZvXPoITzAQCf8MTpSPaSBEvsbC/nCF8iC0vjxJKasfG0M
	MgSkiAG1yTZSs0d+bFSQVaZHSj6HL9QANw7sz9w1hdR4AEheSRYHgoy0CKJN3lEa
	4KgXkg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcd9df2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-amlogic@lists.infradead.org>; Thu, 10 Dec 2026 18:00:30 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f09a37f41dso10735315ad.3
        for <linux-amlogic@lists.infradead.org>; Thu, 10 Dec 2026 10:00:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925630; cv=none;
        d=google.com; s=arc-20260327;
        b=UzQKnpXMzBER7CNSl//QwNHWl6ABdX9dPq0X1gbsat03BoX833OmYrs64p6tDsZHUB
         Bkva6HZ+FUdtDbH4i1V6tqVVVf2NYfhScRuYTtsAmNXxkF0IlanY/0yfEaNkmg7eoGXg
         EdWlDVEHhHSTT5eh5h74HjC0vXaT6nRcvbUOKmitArW9lE+xZSuuAkJt5OWfPn2Tp0KN
         TJThY9uwRrdxUa0qQHg/UFZbZw+9NuTXpD2ditK9I9iyLzCmaBpZCHFxAonalQcuTZ5e
         4gChSY22re9t3yWczm1oIcYhe+aD5kTCcm56kei/RBKix/HMIuyPsqKDaBtvwJXaRrQ9
         EYMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XW8NU7XB+kYWPvyawO9o4nymFwCRlXG3Im4ip6HS58g=;
        fh=8zLVX6H3hligDuzjedfQaH+Md8zO3yh9++2JOHu+tFY=;
        b=fNxxS02VKCIXnx5NBuyaUyr9ihbX1swuZKgnPWTicGBVjWuBDcS27yGXC2ONa7iVRZ
         oRt6wqPPY+i5bolqupl0reMn9dY/fOxscT5NMlF4DlTZjJRWGEWnAiBeo76nVv/8P9x5
         +5DDNjizKWmOa/wn29mQRr38MWWc+c6Au7vodljausPUdzP9n6Lvpzuo5xNlNeRuWmoq
         fYdYrTKk6svU0BJ9UyWychF71ExPqNsxc7DP9V+qBX0dxEqdvylu2PdpGf2gEuPgpun+
         MHGD1V/mdAh7BYFuP8Sdhl7HJN9l58XP0s/WKtDnoyghPhaqZMlrmuiQXrzD4i83HUnv
         i+xQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925630; x=1797530430; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XW8NU7XB+kYWPvyawO9o4nymFwCRlXG3Im4ip6HS58g=;
        b=iDJ7yD41XAES2v6rwUmEen+BH0KBoY+PIVBaXFQwvjdmFs1wc4WhyEkBG+ahpCOE2t
         fpiUCVZ+lRxVQ0P/YTWuG/6NE72f+RpVapyk/UwmlOX+HQn8ckfN5fex3pzcSTKrX8GO
         pkT37LVd2fSbe9Pj/tnnjIF+9Mwqwi5B8fTBDFPZZ5kVYCiODtscu17aUGZtSiu55pxq
         UCVRCjrxGgmvxpFaod23qoL61vEFGngdFApf2/YHAbe2Bx/Hofjhrat7v/B9UcJ6edBO
         oAJBnZzyR53qQaO+7VnUbPa76hKxjxYJzEV+/8q1X9ZcTlTR+a2M9iXwk9cU4SRTw32T
         FdDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925630; x=1797530430;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XW8NU7XB+kYWPvyawO9o4nymFwCRlXG3Im4ip6HS58g=;
        b=V+TH/VABdNuPwGiPeEv18gyHYdEfRKq26xfMqG95Gk+sGVRdfdJzzp+ZfKjfbazH8r
         a9OLFde8QxFzg5Czv+jmXEYp3poBxJWQjRLMODWrV/ngcR2c3M0sAV9luj9ELwfMjj9x
         isQ9hY8GwG8slluL6UpB9gv4uTpYK1JDP/vndFujpvMa0rEqbHZEAaJVmNdoen79iYCP
         73BwVWWEHhpSpe4UB3JOes0xmMxEptbvOuX7kOQokGWzWXliMLpL40F1jrmfNSjRtMkk
         ut1UvRBVyInrfFsWVM5x2BAbl5Rxuiy4RPiGdTYMjNP6GdwzS7JREQAvtbJpVsR79G4F
         d6BA==
X-Forwarded-Encrypted: i=1; AL+hErGH1KfOfyqkoTM6KeFRDjen2By2yKASouRfmFXIvhdWk7Ncyp3wtmEvrr5UwuBKrm5HxjPsVCxLoF6dpSxG@lists.infradead.org
X-Gm-Message-State: AB4q+uGpUfTb8ylHbe1lM7zaXP2v02/Tla5dVf2uZiwQCWkHtyS+Z0ZP
	o53VBwXnMAKE0HvHDWNtDUhpATBXUPEpj3EvpY8XRop1lGQAgjqMjj7gGWW5WnJrmSj9Xl/Edpq
	TON07jcraVx53Ctirox969GkY+2sFu8/4jyI4hdE9aqI3/9mPtqAJklclc8dsMy1NHAvkLKLB7p
	K69MxjftEm70SWXA/4O3SA46FIIPJpmiEck3MzMz791mWgvwqB
X-Gm-Gg: AZFdTZegmK8ABkqk2j/hEhB/6iqJdtmA2bbht8o5LhzaO11VyeuNNifpSGGMViprqpA
	a6mJaCIP4JncrkgZ4KTYb3QoB8U+PkEeXctc2HHXTpaPczPsuhYXJLDddDWZYdhPiOz5sgckmYc
	LDbbQ+9EH0H5PF+G4K2PoMxs8Rj5D3jT8lp43jABpP7RU3XLPqwIcezz2iQg==
X-Received: by 2002:a17:902:ebcd:b0:2ec:ff7f:6f8 with SMTP id d9443c01a7336-2f47ba1059amr1488155ad.57.1796925629818;
        Thu, 10 Dec 2026 10:00:29 -0800 (PST)
X-Received: by 2002:a17:902:ebcd:b0:2ec:ff7f:6f8 with SMTP id
 d9443c01a7336-2f47ba1059amr1487565ad.57.1796925628678; Thu, 10 Dec 2026
 10:00:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127113326.390398-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261127113326.390398-1-202300460064@mail.sdu.edu.cn>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:16 +0100
X-Gm-Features: Aa3M54qANPZWrmiULoUbKF35spUIvYumfwhcrWnSLgcBkZBvCMokpMxgR-GAlI8
Message-ID: <CAPx+jO9_Y76WSk86yOBKD9TrFXxWdpkYK3v-iPpE=FOt+DuXbg@mail.gmail.com>
Subject: Re: [PATCH 0/2] pmdomain: amlogic: Add teardown for EE and secure
 power domains
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: ulfh@kernel.org, neil.armstrong@linaro.org, khilman@baylibre.com,
        jianxin.pan@amlogic.com, jbrunet@baylibre.com,
        martin.blumenstingl@googlemail.com, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-amlogic@lists.infradead.org
X-Proofpoint-GUID: LEyTZOYPCOdyE0PskMm8zFrtnO2cIpy2
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1ae8be cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=u168348wJpTsx5GmCvMA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX1jgHUBZJ0YNX
 eFIqwBXJmLR55zFLEWlXDbYVx3CEMSijSyAVAt5HKfimFLD7b1vOoT6oV3WU6V1ZUYlCYvyavmg
 Oq2Q13H867Ultubo923jSGrCrOsgr4A=
X-Proofpoint-ORIG-GUID: LEyTZOYPCOdyE0PskMm8zFrtnO2cIpy2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX6AqmNJJjX8I5
 Iayj1Zer56HxTM6K1ESdu4Gt1GjTZun/irIPXqJQat2dtzcL3CdNxUkaetvF4nVGj51NCUjRwS4
 I/VD+C3BHIVqco+YEMn+uC5tC4KYuByZrxAZZIqDNXrxUvxHXcLWOQ9w5PWinumquOJ5ZImIzVF
 PKfgfLTYspN/9yKMvSwHFDIynaI0wpQ/VuRB+Uz9/AE60wtTwkRl5yb6Rmick0hSs6butOrwPPu
 TaSboiBIf44cBCQz82VZQUuWmtVwo4uClvz5iRXmcSWoAt8KNCJAYjxawEIju5sSSaVsNKkRRiC
 H85kD4RhDm6cLWXoFt9IYlnmYxus68bbibM8r2qyjsG+tIZ3D3lFRNSreNKAC7M8kFS8hulcoA9
 3Jgxq4ZI6brxpFdL/M1qKXXtolhngeAJhiN/iuBLN0gKBQ8arTfSHabHDsR9b3Q+MTr0WOyyLKr
 BSFzdTM3nchtbH8+xrQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_100032_072661_E43511BD 
X-CRM114-Status: UNSURE (   9.30  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBOb3YgMjcsIDIwMjYgYXQgMTI6MzPigK9QTSBUaWFuIFh1ZWNoZW4KPDIwMjMwMDQ2
MDA2NEBtYWlsLnNkdS5lZHUuY24+IHdyb3RlOgo+Cj4gRnJvbTogVGlhbiBYdWVjaGVuIDwyMDIz
MDA0NjAwNjRAbWFpbC5zZHUuZWR1LmNuPgo+Cj4gVW5yZWdpc3RlciB0aGUgZG9tYWlucyBwdWJs
aXNoZWQgYnkgdGhlIEVFIGFuZCBzZWN1cmUgcG93ZXIgY29udHJvbGxlcnMKPiBkdXJpbmcgcmVt
b3ZhbC4KPgo+IFRpYW4gWHVlY2hlbiAoMik6Cj4gICBwbWRvbWFpbjogYW1sb2dpYzogVGVhciBk
b3duIEVFIGRvbWFpbnMgYW5kIHRoZWlyIE9GIHByb3ZpZGVyCj4gICBwbWRvbWFpbjogYW1sb2dp
YzogVGVhciBkb3duIHNlY3VyZSBkb21haW5zIGFuZCB0aGVpciBPRiBwcm92aWRlcgo+Cj4gYmFz
ZS1jb21taXQ6IDRkY2U5N2M2YzI2NTU0NDM0MmU3MTZlNjJmZDI0YmJiMjMyNTkwYzUKCkFwcGxp
ZWQgZm9yIG5leHQsIHRoYW5rcyEKCk5vdGUgdGhhdCBTYXNoaWtvIGhhZCBzb21lIHRob3VnaHRz
IGFib3V0IGNsa3Mgbm90IGJlaW5nIGdhdGVkIGluIHRoZQpwcm9iZSBlcnJvciBwYXRoIGFuZCB1
bmJpbmQuIEkgdGhpbmsgdGhhdCBkZXNlcnZlcyBhIHNlcGFyYXRlIHBhdGNoCnRob3VnaC4KCktp
bmQgcmVnYXJkcwpVZmZlCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmlu
ZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1hbWxvZ2ljCg==
