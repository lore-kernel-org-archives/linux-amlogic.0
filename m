Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF157606A32C
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 07:58:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yB1RRkaj;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=wN7nnrOE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=liMv69WZrBk/MqsePjxdswr9O1S5XE8Q4YPYwArcHYQ=; b=yB1RRkaje0Xeutaa0CddtVKzgP
	kctP7Ew9eSqXyEXdVA+QxouoEiEREWh4N0Mm0Q8QjfTr5mBW8zoKrYgFGsELH1GATMx4uphCBtjRY
	JAjStkfVJkP6IrKK3onUuRwUAX+mK7AUd4yqRRAg7u74ELJ1ifYOoEPc+y+kHYeRr4CuhLXUyZaq1
	hqlydhJ8duL7XAo/nOPsLLk0KtPF4SALlDr65ZQuwDcIHsUH6bM8KHbLOOqo+g1A9Xum1/V4FK/HA
	JFMku58X9oc7m7guvUYbIqvMBXX3W7IJueoNVoy5grHdVzE/x7+PbmPm2g1jeKaYLZwPxiRZpS8Qu
	ebTp/s5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1i3-0000000DmyO-11cP;
	Thu, 03 Dec 2026 07:58:31 +0000
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1i0-0000000Dmxl-2ihj
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 07:58:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dpg+jP+NWvI5iL13WJUbiNxlBiejwCSqhstHJU1slmOl0Gjjmoto+5wkp7Qeh8SI1pY46AYvfc1lcYxwmvvlMXcQACXOvbxcWklxgoveZNRIty5Z3Yb2sauJJcuXMgVlSOqE41keQZbLoXL3gjGi/0Oo2fdwhReWe4V6ZUThXTE8yoXBbrd+iX6mjF9I2TWxJ/V8m8Ukqtb54d3vbVw6lXw8b4D/acYk6ex25m+KWzzWGo2ovrSLSaDo9LCjw6vbT39zwiz5A/iOx9cHeAHbI9XxWsqtWfO6EcbTNnbOYbBrXOrM9LPNs1X0ZoavdbXanb4gaw58BUFu//o55gST5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YUuCnJc60QVtWm+y8+Sc36Fc0XW6tlxae49G/vMk8UE=;
 b=dMwVrtz8UMbtFkxtctPUctXQyW00KKOwsOxXNjF1O6eR7nBgXRdxdfbo+CmhbibOUcnWog91kPSK7mS81vGHzKlXCmm5SpWXqZnn/2YJIBMraY3pvn4E4ITpA0BYTJ/W8GiAu8bOqRCgJYjSH4toDCZvbrX21zKr7cv1m1M3njhJCsRK/llZS0D5i8fHhpF4Fx2VKrtPwggKyKtBaUZWpSe05gcCigQfYkWemqqtcxyscNqvp8ZGmaY3oneUd0vTXUEu0oTIflecOpqy8IrEM60NQYirF9hTVbL+RroT7kUAa/SY5TO8LQsR//fhN6GjeQ8jxtaO+p0GhK17Fbq5ZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YUuCnJc60QVtWm+y8+Sc36Fc0XW6tlxae49G/vMk8UE=;
 b=wN7nnrOE2mnrKlYwF/GVPbi+jaCs02tBCj553zCDlJngiL0cALhnBZHE5Qq/MCcp6melDe05RxblCwQtWgty+X6TL9B6qqq0N1m3JyceHluidgUY+L8SEpypz1MyiSPwTRg1hOofFNE3f34fq/KOdL87vcFuDfgpuoAazyfogN+AblCwk40X4tOyXTi/S1kqdxGMqwmDH2dNCGwGYDvTyPP/T3sYsYqB6r+/GBxm/awaSpIjVYQnMhYAVYHsox+khW7T/IdipVEvLCT4cnMa9K4ljtnr8K4YnuA7+pMpcOynfW4fV8o/zw6vf7KEB6+xMfxoqDKTKKCMWyNjFDoZfA==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by SEZPR03MB8183.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 3 Dec 2026
 07:58:18 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%3]) with mapi id 15.21.0662.012; Thu, 3 Dec 2026
 07:58:18 +0000
Message-ID: <64c28a7f-9efd-488c-b78c-4f44b90a5d0b@amlogic.com>
Date: Thu, 3 Dec 2026 15:58:16 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC RFT v3 01/13] clk: divider: Add
 CLK_DIVIDER_INVALID_ZERO flag
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-1-f85a4460fd80@amlogic.com>
 <sashiko-outbox-242919@kernel.org>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <sashiko-outbox-242919@kernel.org>
X-ClientProxiedBy: SI2PR02CA0050.apcprd02.prod.outlook.com
 (2603:1096:4:196::11) To KL1PR03MB7149.apcprd03.prod.outlook.com
 (2603:1096:820:ca::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|SEZPR03MB8183:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6002f0ae-a92f-4216-85cc-0013b1ad6859
request-id: 48184e42-5afe-4bd4-b38c-08df51133127
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|11063799006|4143699003|261009221227099003|261009223027099003|18002099003|22082099003|261013131602099003|10067099003|261028144727099003|261026140227099003|56012099006|261026121527099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: cgsfx/2twYCXmZsqH46rNAAIBhR2sQSJJZ3y3bETTEaby+AHjKNU+gjn3HmbpIfGiuO+n53Q5sEt3Be/1ZEQqMa+R6vyyoCN0vDdecZhIJOy9nWKBvi0YVhbcISBiJnom2kODlEm1w/bMMFfp/dRyF/3bi7RAWuYbRwkKe8CPqjqGB944p6h7S/iY2lakBK6stO8iT3M/5sescrXCStAjRqr5AxdCtTS6ZnOjEVVfqAp7omJGPkQSNWUAtRbXLd9qN4iHkSW/ibHULstn0E7eA1TGGp20o10j+6b8XS7nfS/WO1S7Kz3xc758rEA8Oe9nJLXt3rjQxt1YS4POAoyrcLNiLx6MXNPMQd+ILuvsJU4QRgc5Y7Btn4PD8wir8kg8cOkUOjzgNDYoNyXf2orkogga1b1ZpohwM0+S+ox6HEMqsqP0xboOrQe0WKHMcwm7doBPRSn7tacfM/ojygsDWlbJkzuMWOTOdHvgM+zmFPIZZngSYC2pSKkgUdVfNcw3jjM7wPTn4lqkw4knBmmmdr5DBysCZB3ErFLhpaTtIvGGLXTlYL/doSja5FNugRZ5t1L5xbm/cYBfZSel5JiukW0cy7QWZYq1c2Z8nPzcDc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(11063799006)(4143699003)(261009221227099003)(261009223027099003)(18002099003)(22082099003)(261013131602099003)(10067099003)(261028144727099003)(261026140227099003)(56012099006)(261026121527099003)(261022105027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OGxXTG1MR09ORFhtSitzS0VHT2hpK3dZaDJCYVNXOVoxUURKVVRURjVlR0p3?=
 =?utf-8?B?cU96enhWTUlmVSt2K0ljK2Z1ejJ3R2tHOG1Qclc4a1A5MFhVUWJXbXNzdlln?=
 =?utf-8?B?d2pDaWkreHVDakZBajNhdG1vQitMT0taM3RBUndmTXBlLy9raW52Wlk2cXJw?=
 =?utf-8?B?cXFtUHVtQjJvNTYxOE8zellvblRYUFNUQnB0alYwSWtYdWJvUXdUQTBFY3ow?=
 =?utf-8?B?U2hrMS90dVFoZnhOd3lQQ0ltcHZOaHUwd2ozanFWNkVNTnpKeTJ0N2Vxb0di?=
 =?utf-8?B?dTNEMEUvcnNNYTFMOWdvRC9MWWJnMHUxQ1Z3aVlWakRtT0JvZUlXZ2Rla2xI?=
 =?utf-8?B?bk5ieCtkMXZoT3ZVa3YwMjJSNUhMemduYVd1Z0p3SERvaytmSHFSRmJzOUxn?=
 =?utf-8?B?eTIyd2U5aERQVU5WcFQ4Z1pEYVE3bEdzN25MY1liNFFzMXRlQjJtVllaTmp6?=
 =?utf-8?B?WjAwSnBWWmNPVm1tamROdlhBUVUxL0Izc3YxUm5tRmZkcmFCVWRJMHBnNWZ1?=
 =?utf-8?B?anJzdXFKT1dGdllhMjdGeHNaZjdIMnJzN2NLZndsdTR6T0ptVE9wVkE4U3R5?=
 =?utf-8?B?UzVoZ1dXcnc2bitVYTRWTkJkMUhYMWtPUnk4YllIZU8xcTZCZjI5eldRR3Zh?=
 =?utf-8?B?M3dtK2JxdkZvN3RodmpQWlE2WmF6OFpqRXdKVGNFOUp4U0h2RG1WMkRBcmRJ?=
 =?utf-8?B?UWt3M21OQnlPTUNYN0lNam9sck9jVWRUczRkckNRZnA4Qjdydk1CYmVnRmZT?=
 =?utf-8?B?QTVHM0c0eFl0NWVqY0FxNGVDWjdlcDhTWkowcUxSbVdDZjZjWjJZVU5HNk5V?=
 =?utf-8?B?cVpSL0JJNnR0OHRzVlFUYkZXajZuQllkd3dsYnh4NXlKUVhGVm9uMmVlaWZq?=
 =?utf-8?B?QzR6RHlubTNXV2N1enQxUFQ5elI1R0psU3k1cXdQNSszTDlPQVB4VEZoQkkw?=
 =?utf-8?B?VDRpVklXczVadTRZUkZ6aTNzZ041TVc5aUhkVG9CU3hrcVR6bHNWVTZBVFpr?=
 =?utf-8?B?K2Z2OTdyK1A1L2VyeHhhTjhwOUpENVNObnR5RUZXeFBKMkFLS0Znazl4ZXdG?=
 =?utf-8?B?cmQ1Lyt3ekh4dWdCQXAySFZBSmU1dUFUSFFaOTQ4UGtZZlF2bXlVb1hRR1Mx?=
 =?utf-8?B?azNSbFltVVdFdFhNYmJUelZlUnFNVS8yY3MraTJkeXhhbWJnazBHQnp4MHE3?=
 =?utf-8?B?Z0kraVNGak4xbWQxZ2xLQjBvOHZLYUlMbzltcXcyTlg2TWc0QU90R2syeGhU?=
 =?utf-8?B?K3BSZDhnZFdmVGwzczNKNmp0R1dtZUU3cDNYb0R2QVdzMkZVbk8xY0YrY2dM?=
 =?utf-8?B?MXo3UHF5K09lS0lRTUJXM2RzUi9YeU5sQUg5UkVqQldiUlM0VzNDT1NRbTZR?=
 =?utf-8?B?cGhuQTVpYmN2RTZtcUdSYnJCSG5MT3ZtbE43bmFiRXJqeS9FQU1BNFo5OWsr?=
 =?utf-8?B?dWc2eFVVUzVhL0IzcXRaOUdKRXVuWnlESnZQd293dVpCaVJPdmtPTEovWXd0?=
 =?utf-8?B?bi9mTktRbmJJZEZXR3l3VTBVZFYvRi85N2l6UVF3U1NwaS96U25xNytETExD?=
 =?utf-8?B?TThkUVpCVzJJZFVnUlpQM3JFdUM1YXpFOHA3T1d0cWNUOVFWNndWTFFaSTEv?=
 =?utf-8?B?amsvSVl5S2hDSUdVNHVVNVBybnMrM2c0ZVpBcktYSGRmczlCeWtDSElPbTJa?=
 =?utf-8?B?SCtLNmloWFA4OCt4bWw2eDM4aVB1S0ZpSktIamJMNUkyNnRYMTdPTVZ0SWlu?=
 =?utf-8?B?RWk5cmRySXZhQ0s5S3JMQ2ZUUU9iWHNNT0JQQ1pleWw5aThVUXU1ckp1NEtH?=
 =?utf-8?B?ZDMrTGhqdDVUdEM4RDYrRGZJVTArQ1ZmTkFiTDYzbU5DQW5rR3ZhTGNMcDgr?=
 =?utf-8?B?V1BlYzVKWXdrVTdOVFM2ZENlSjJQdUc3dUJpY3djU08yWStZY3JsS2R2NFJq?=
 =?utf-8?B?QXg0YkJ3OUU2cURsT2hGRi8vVE91WG8rckJpdDBsc3oxanVUTVpHakxvT2dj?=
 =?utf-8?B?M1ZHZTQydXJBcHlHV2RrTU5BNEFOQW4xaTRnOWtId29wV2ZrV1VJNTlLUk0y?=
 =?utf-8?B?Y25GSEM3Y1lpZ0VNS3hCRnh6STcvSVBzaEdrWUpBM0oyVzhCU2wvd05YOG9F?=
 =?utf-8?B?dVlUSnhmeTd5RUlLeElTbnJCM3RKNnlFU0VucGZTWDFqMnczVG5MZFMyUEVX?=
 =?utf-8?B?anZyM0dIWTI2VVh2TGZvUytwdFdHOWlpazUrL2N4L1JVWFpaNHk3aUorSFJT?=
 =?utf-8?B?MU1uUU1JQVB3czBEMW9kZFVsYWNyQkFlRkZrVDdrb3g2R2ZIS0ZHYUVrVExL?=
 =?utf-8?B?Y05lRHBzUlVHMnBuN1hENEdLdnJZQUhUNGlwd0l4ZmlmUHlUZjZ1dz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 48184e42-5afe-4bd4-b38c-08df51133127
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:58:18.2121
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AK5WkF4vYQVFZlvwS2or1M66tsbRurWN3KCS0NjC8oLcw0ojmFrqUBgX7J/Odwk5wzHGMUaiBgfxycau4+ILLA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR03MB8183
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_235828_735036_06BB5539 
X-CRM114-Status: GOOD (  15.11  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ck9uIDEyLzEvMjAyNiA1OjEwIFBNLCBzYXNoaWtvLWJvdEBrZXJuZWwub3JnIHdyb3RlOgo+IFRo
YW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2aWV3IGZvdW5kIDEg
cG90ZW50aWFsCj4gaXNzdWUgdG8gY29uc2lkZXI6Cj4gLSBbTWVkaXVtXSBjbGs6IGRpdmlkZXI6
IGRpdmlkZXJfcm9fZGV0ZXJtaW5lX3JhdGUoKSBpZ25vcmVzCj4gICAgQ0xLX0RJVklERVJfQUxM
T1dfWkVSTwo+IC0tCj4KPiBjb21taXQgNGU3NTliODUyMTdmMTZkMTc5ODgzY2QyYTYwN2Q1MTJh
OGE3YzBhNQo+IEF1dGhvcjogSmlhbiBIdSA8amlhbi5odUBhbWxvZ2ljLmNvbT4KPgo+IGNsazog
ZGl2aWRlcjogQWRkIENMS19ESVZJREVSX0lOVkFMSURfWkVSTyBmbGFnCj4KPiBUaGlzIGNvbW1p
dCBhZGRzIHRoZSBDTEtfRElWSURFUl9JTlZBTElEX1pFUk8gZmxhZyBzbyBkaXZpZGVyX3JlY2Fs
Y19yYXRlKCkKPiByZXR1cm5zIDAgaW5zdGVhZCBvZiBwYXJlbnRfcmF0ZSB3aGVuIHRoZSBkZWNv
ZGVkIGRpdmlzb3IgaXMgemVybywgYW5kCj4gbWFrZXMgZGl2aWRlcl9yb19kZXRlcm1pbmVfcmF0
ZSgpIHJldHVybiAtRUlOVkFMIG9uIGEgemVybyBkaXZpc29yLgo+Cj4+IGRpZmYgLS1naXQgYS9k
cml2ZXJzL2Nsay9jbGstZGl2aWRlci5jIGIvZHJpdmVycy9jbGsvY2xrLWRpdmlkZXIuYwo+PiBp
bmRleCBmNjgyMTZjNjVkM2RmLi43NGFlMjAzZTVmZjhhIDEwMDY0NAo+PiAtLS0gYS9kcml2ZXJz
L2Nsay9jbGstZGl2aWRlci5jCj4+ICsrKyBiL2RyaXZlcnMvY2xrL2Nsay1kaXZpZGVyLmMKPj4g
QEAgLTE0Myw2ICsxNDMsOSBAQCB1bnNpZ25lZCBsb25nIGRpdmlkZXJfcmVjYWxjX3JhdGUoc3Ry
dWN0IGNsa19odyAqaHcsIHVuc2lnbmVkIGxvbmcgcGFyZW50X3JhdGUsCj4+Cj4+ICAgICAgICBk
aXYgPSBfZ2V0X2Rpdih0YWJsZSwgdmFsLCBmbGFncywgd2lkdGgpOwo+PiAgICAgICAgaWYgKCFk
aXYpIHsKPj4gKyAgICAgICAgICAgICBpZiAoZmxhZ3MgJiBDTEtfRElWSURFUl9JTlZBTElEX1pF
Uk8pCj4+ICsgICAgICAgICAgICAgICAgICAgICByZXR1cm4gMDsKPj4gKwo+PiAgICAgICAgICAg
ICAgICBXQVJOKCEoZmxhZ3MgJiBDTEtfRElWSURFUl9BTExPV19aRVJPKSwKPj4gICAgICAgICAg
ICAgICAgICAgICAgICAiJXM6IFplcm8gZGl2aXNvciBhbmQgQ0xLX0RJVklERVJfQUxMT1dfWkVS
TyBub3Qgc2V0XG4iLAo+PiAgICAgICAgICAgICAgICAgICAgICAgIGNsa19od19nZXRfbmFtZSho
dykpOwo+PiBAQCAtMzgwLDYgKzM4Myw4IEBAIGludCBkaXZpZGVyX3JvX2RldGVybWluZV9yYXRl
KHN0cnVjdCBjbGtfaHcgKmh3LCBzdHJ1Y3QgY2xrX3JhdGVfcmVxdWVzdCAqcmVxLAo+PiAgICAg
ICAgaW50IGRpdjsKPj4KPj4gICAgICAgIGRpdiA9IF9nZXRfZGl2KHRhYmxlLCB2YWwsIGZsYWdz
LCB3aWR0aCk7Cj4+ICsgICAgIGlmICghZGl2KQo+PiArICAgICAgICAgICAgIHJldHVybiAtRUlO
VkFMOwo+IFtTZXZlcml0eTogTWVkaXVtXQo+IERvZXMgcmV0dXJuaW5nIC1FSU5WQUwgaGVyZSB1
bmNvbmRpdGlvbmFsbHkgYnJlYWsgcmVhZC1vbmx5IGRpdmlkZXJzIHdoZXJlCj4gYSB6ZXJvIGRp
dmlzb3IgaXMgYSB2YWxpZCBkaXZpZGUtYnktb25lIGJ5cGFzcyAoc3VjaCBhcyB0aG9zZSB1c2lu
Zwo+IENMS19ESVZJREVSX09ORV9CQVNFRCB8IENMS19ESVZJREVSX0FMTE9XX1pFUk8sIGxpa2Ug
REVGSU5FX1NHMjA0NF9ESVZfUk8KPiBpbiBkcml2ZXJzL2Nsay9zb3BoZ28vY2xrLXNnMjA0NC5j
KT8KPgo+IFdoZW4gQ0xLX0RJVklERVJfSU5WQUxJRF9aRVJPIGlzIG5vdCBzZXQsIGRpdmlkZXJf
cmVjYWxjX3JhdGUoKSB0cmVhdHMKPiAhZGl2IGFzIGEgcGFzcy10aHJvdWdoIGFuZCByZXR1cm5z
IHBhcmVudF9yYXRlLCB3aGVyZWFzCj4gZGl2aWRlcl9yb19kZXRlcm1pbmVfcmF0ZSgpIG5vdyBy
ZWplY3RzIGl0IHdpdGggLUVJTlZBTCBpbnN0ZWFkIG9mIHRyZWF0aW5nCj4gZGl2IGFzIDEuICBU
aGlzIGJyZWFrcyBjbGtfcm91bmRfcmF0ZSgpLCBjbGtfc2V0X3JhdGUoKSBhbmQgcGFyZW50IHJh
dGUKPiBwcm9wYWdhdGlvbiBhY3Jvc3MgcmVhZC1vbmx5IGJ5cGFzcyBkaXZpZGVycyB3aGVuIHRo
ZSByZWdpc3RlciByZWFkcyAwLgoKCllvdSBhcmUgcmlnaHQuICdDTEtfRElWSURFUl9BTExPV19a
RVJPJyBpcyBub3QgdGFrZW4gaW50byBhY2NvdW50IGhlcmUuCgpJIHdpbGwgdXBkYXRlIHRoZSBj
aGFuZ2UgbGlrZSB0aGlzOgoKMzc2IGludCBkaXZpZGVyX3JvX2RldGVybWluZV9yYXRlKHN0cnVj
dCBjbGtfaHcgKmh3LCBzdHJ1Y3QgCmNsa19yYXRlX3JlcXVlc3QgKnJlcSwKMzc3wqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBjb25zdCBzdHJ1Y3QgY2xrX2Rp
dl90YWJsZSAqdGFibGUsIHU4IAp3aWR0aCwKMzc4wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqB1bnNpZ25lZCBsb25nIGZsYWdzLCB1bnNpZ25lZCBpbnQgdmFs
KQozNzkgewozODDCoCDCoCDCoCDCoCDCoGludCBkaXY7CjM4MQozODLCoCDCoCDCoCDCoCDCoGRp
diA9IF9nZXRfZGl2KHRhYmxlLCB2YWwsIGZsYWdzLCB3aWR0aCk7CjM4M8KgIMKgIMKgIMKgIMKg
aWYgKCFkaXYpIHsKMzg0wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBpZiAoZmxhZ3MgJiBDTEtf
RElWSURFUl9JTlZBTElEX1pFUk8pCjM4NcKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgcmV0dXJuIC1FSU5WQUw7CjM4NgozODfCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoC8q
IFNhbWUgYXMgZGl2aWRlcl9yZWNhbGNfcmF0ZSgpOiBhIHplcm8gZGl2aXNvciBpcyAKYSBieXBh
c3MgKi8KMzg4wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBXQVJOKCEoZmxhZ3MgJiBDTEtfRElW
SURFUl9BTExPV19aRVJPKSwKMzg5wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAiJXM6IFplcm8gZGl2aXNvciBhbmQgQ0xLX0RJVklERVJfQUxMT1dfWkVSTyAKbm90IHNldFxu
IiwKMzkwwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBjbGtfaHdfZ2V0X25h
bWUoaHcpKTsKMzkxwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBkaXYgPSAxOwozOTLCoCDCoCDC
oCDCoCDCoH0KCkxpbmVzIDM4N+KAkzM5MSB3aWxsIGJlIGFkZHJlc3NlZCBpbiBhIHNlcGFyYXRl
IHBhdGNoIHRvIGZpeCBhIApwcmUtZXhpc3RpbmcgZGl2aXNpb24tYnktemVybyBpc3N1ZS4KCkxp
bmUgMzg0LTM4NSB3aWxsIGJlIGFkZCBpbiB0aGUgMDEvMTMgcGF0Y2guCgoKV2l0aCB0aGVzZSBt
b2RpZmljYXRpb25zLCB0aGUgbG9naWMgZm9yIGByZWNhbGNfcmF0ZWAgYW5kIApgcm9fZGV0ZXJt
aW5lX3JhdGVgIGlzIGFzIGZvbGxvd3M6CgogwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqByZWNhbGMgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgCiDCoCDCoCDCoCDCoCByb19kZXRlcm1pbmUKCklOVkFMSURfWkVS
T8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgcmV0dXJuIDAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqByZXR1cm4gLUVJTlZBTAoKQUxMT1dfWkVST8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgcmV0dXJuIHBhcmVudF9yYXRlIMKgIMKgIMKgIMKgIGRpdiA9IDEsIApDb250
aW51ZSBjYWxjdWxhdGlvbgoKTm9uZcKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIFdBUk4gKyByZXR1cm4gcGFyZW50X3JhdGXCoCDCoCDCoCDCoCAK
V0FSTiArIGRpdiA9IDEswqBDb250aW51ZSBjYWxjdWxhdGlvbgoKCj4gLS0KPiBTYXNoaWtvIEFJ
IHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDEtbWVzb25f
cmVmYWN0b3Jfbi12My0wLWY4NWE0NDYwZmQ4MEBhbWxvZ2ljLmNvbT9wYXJ0PTEKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFp
bGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
